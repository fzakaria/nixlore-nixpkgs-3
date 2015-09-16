From: "o11c" <o11c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing NixOS in a container with a non-NixOS host is painful
Date: Wed, 16 Sep 2015 09:18:29 +0000
Message-ID: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884
X-GitHub-Login: o11c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I installed NixOS into a `systemd-nspawn` container on a Debian host. I found this was quite painful.

I was using Debian stretch (testing), but backported systemd and systemd-container 226 from sid (unstable) due to https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=792882 - anyone wanting to install NixOS under systemd-nspawn should make sure systemd-nspawn is working first with some simpler system (e.g. by `debootstrap`ing jessie (stable))

Links to not-very-useful documentation:
- https://nixos.org/wiki/Install_NixOS_on_Linode - way too many steps
- https://nixos.org/wiki/How_to_install_NixOS_from_linux - gave the download and unsquash instructions, but then gives unnecessary commands to edit init to start bash instead of systemd and chroot manually.
- https://nixos.org/wiki/Install_NixOS_as_OpenVZ_guest - links to obsolete tarballs and refers to commands that no longer exist.
- https://nixos.org/wiki/NixOS:Containers - has a useful `configure.nix` to disable grub, but all the commands require a working nix host

Steps to reproduce:
- Create `/etc/static/os-release` on the host because Nix ships absolute symlinks, which is a bug. Per `os-release(5)`, if `/etc/os-release` is a symlink, it must be relative. While NixOS doesn't use `/usr/lib/os-release`, the same principle applies (and there are multiple symlinks to follow - all need to be relative). This bug is obscured when the host is also NixOS because it also contains a (wrong!) `/etc/static/os-release`.
- Download http://nixos.org/releases/nixos/latest-iso-minimal-x86_64-linux
- Extract the squashfs from the ISO.
- Then extract the contents from the squashfs. It would be awesome if a runnable NixOS system could be available from a tarball (which does not require tools that probably weren't installed) instead of requiring these steps; the only tarballs I found were 4 years old on the OpenVZ page.
- Use `systemd-nspawn` to start the contents of the squashfs, and bind-mount the path you want to install the real NixOS system to /mnt. Entering it in any other way will clobber the hosts's UTS and mount namespaces - nixos-install doesn't form its own until far too late.
- When systemd bails out, press enter to use the rescue shell, that is enough.
- Copy /etc/resolv.conf from outside the container to inside it.
- Create /mnt/etc/nixos/configuration.nix with `boot.isContainer = true;`
- Run `nixos-install`. Note that if /mnt/ is not a mount point, nixos-install will bail out for no good reason, there should probably be a --force if people want to mv it later.
- Leave the squashfs container, you're done with it.
- Create `sbin/init` in the real container as a relative symlink to `../nix/var/nix/profiles/system/init`. If you were fancy, you could do some sort of menu that lets you choose a profile.
- Create `/etc/profile.local` containing `if [ "$TERM" = vt102 ]; then TERM=xterm; fi` to fix systemd's braindead agetty settings.
- Start your new NixOS container with `systemctl -bD $container_path` (or `machinectl start $machine_name` or `systemctl start systemd-nspawn@$machine_name` if it's in `/var/lib/machines`) and enjoy!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9884
