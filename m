From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Tue, 20 Jan 2026 21:02:27 +0000
Message-ID: <32588.c3774935949@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-3774935949
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue about 8 years later!

A disk that fail to mount makes a NixOS system unusable.

---

I had an SSD die that was mounted through my config.

I removed the mount from my config, but nixos-rebuild fails in the emergency shell and also in `nixos-enter` chroot (https://github.com/NixOS/nixpkgs/issues/482080).

Here i am in the NixOS Graphical Live Image:
```
[root@nixos:~]# nixos-enter --root /mnt
install: cannot create directory '/mnt/etc/static': File exists
/run/current-system/sw/bin/nixos-enter: failed to set up resolv.conf
setting up /etc...

[root@nixos:/]# nixos-rebuild switch --no-reexec 
building the system configuration...
...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
Installation finished. No error reported.
Error: Failed to open dbus connection

Caused by:
    Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Command '/nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch' returned non-zero exit status 1.

[root@nixos:/]# mkdir -p /run/dbus

[root@nixos:/]# dbus-daemon --system --fork
dbus[3185]: Unknown group "netdev" in message bus configuration file
dbus[3185]: Unknown group "netdev" in message bus configuration file

[root@nixos:/]# nixos-rebuild switch
building the system configuration...
...
updating GRUB 2 menu...
Error: Failed to subscribe to systemd dbus messages

Caused by:
    Failed to execute program org.freedesktop.systemd1: No such file or directory
Command '/nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch' returned non-zero exit status 1.
```
This issues happens in the switch:
```
[root@nixos:/]# /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch
updating GRUB 2 menu...
Error: Failed to subscribe to systemd dbus messages

Caused by:
    Failed to execute program org.freedesktop.systemd1: No such file or directory
```
It took me 5 hours to get my system to boot again!

Expected behaviour:

nixos-rebuild has to work in emergency mode and in nixos-enter, so a user can fix issues in their config. that causes the system not to boot.

Workaround:

1. Boot NixOS Graphical Live Image
2. Open Terminal
3. `sudo su -`
4. `mount /dev/disk/by-label/nixos /mnt`
5. `nixos-enter --root /mnt`
6. Remove the failing mount from your config. file
7. Build Config: `nix-build /nix/var/nix/profiles/per-user/root/channels/nixos/nixos -A config.system.build.toplevel -I nixos-config=/etc/nixos/configuration.nix`
8. Copy PATH of result
9. Change the PATH in `boot/grub/grub.cfg` (when using GRUB on BIOS/MBR)

I only changed the path of `/init` and got a "magic number" error. After a reboot it worked somehow. I'm not sure what fixed it in the end.

I also tried this command, but it did not add a new generation or grub entry:
```
[root@nixos:/]# nixos-rebuild boot --no-build-nix 
nixos-rebuild: warning: --no-build-nix is deprecated, we do not build nix anymore
building the system configuration...
...
updating GRUB 2 menu...
Done. The new configuration is /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370
```
The "updating GRUB 2 menu" seem to be a lie in this case and might not actually change anything.

---

It might be best practice to add the `nofail` mount option (`fileSystems.<name>.options`) to any disk that is not needed for the system to boot.
