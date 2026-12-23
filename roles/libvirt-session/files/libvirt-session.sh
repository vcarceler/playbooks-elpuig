# Gestionado por Ansible (libvirt-session).
# virsh y virt-install usan la sesión del usuario, no qemu:///system (root).
if [ -z "${LIBVIRT_DEFAULT_URI:-}" ] && [ "$(id -u)" -ge 1000 ]; then
	export LIBVIRT_DEFAULT_URI=qemu:///session
fi
