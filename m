From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Sat, 12 Oct 2019 09:00:59 +0000
Message-ID: <70357.c541304024@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541304024
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Yeah, I'm pretty perplexed :laughing: . I can reproduce the problem 100% in a VM with a minimal gnome install.

 In particular I built two VMs, one with gdm starting on tty1 (at b943338ea58) and one starting on tty7 (b943338ea58 with the fix picked). Inside the VMs I symlinked `tty1`/`tty7` to the corresponding `system/bin` directories. That way I could run `./tty1/switch-to-configuration test` easily.

  Going from tty `1` to `1` always crashed the session, while `7` to `1` and `1` to `7` worked. It didn't seem to matter which VM I started in.

  So here's a sample of how that looked:

  1 -> 7 -> 1 -> 1```
    [root@nixos:/home/hed]# ./tty7/switch-to-configuration test
    activating the configuration...
    setting up /etc...
    reloading user units for hed...
    setting up tmpfiles

    [root@nixos:/home/hed]# ./tty1/switch-to-configuration test
    stopping the following units: accounts-daemon.service
    NOT restarting the following changed units: display-manager.service
    activating the configuration...
    setting up /etc...
    reloading user units for hed...
    setting up tmpfiles
    reloading the following units: dbus.service
    restarting the following units: polkit.service
    starting the following units: accounts-daemon.service

    [root@nixos:/home/hed]# ./tty7/switch-to-configuration test
    stopping the following units: accounts-daemon.service
    NOT restarting the following changed units: display-manager.service
    activating the configuration...
    setting up /etc...
    reloading user units for hed...
    setting up tmpfiles
    reloading the following units: dbus.service
    restarting the following units: polkit.service
    starting the following units: accounts-daemon.service
    the following new units were started: getty@tty1.service

    [root@nixos:/home/hed]# ./tty1/switch-to-configuration test
    stopping the following units: accounts-daemon.service
    NOT restarting the following changed units: display-manager.service
    activating the configuration...
    setting up /etc...
    reloading user units for hed...
    setting up tmpfiles
    reloading the following units: dbus.service
    restarting the following units: polkit.service
    starting the following units: accounts-daemon.service

    [root@nixos:/home/hed]# ./tty1/switch-to-configuration test
    activating the configuration...
    setting up /etc...
    reloading user units for hed...
    setting up tmpfiles

    crashes here
  ```
  Here's a log from one of the crashes

  journal log of a rebuild with crash```systemd
    Oct 12 10:33:20 nixos nixos[1672]: switching to system configuration /nix/store/lqswha7708f92cafjdmlfpclkw8rqica-nixos-system-nixos-20.03.git.b943338ea58
    Oct 12 10:33:20 nixos systemd[1]: Stopped target Local File Systems.
    Oct 12 10:33:20 nixos systemd[1]: Stopped target All Network Interfaces (deprecated).
    Oct 12 10:33:20 nixos systemd[1]: Stopped target Remote File Systems.
    Oct 12 10:33:20 nixos nscd[742]: 742 monitored file `/etc/group` was moved into place, adding watch
    Oct 12 10:33:20 nixos nscd[742]: 742 ignored inotify event for `/etc/group` (file exists)
    Oct 12 10:33:20 nixos nscd[742]: 742 monitoring file `/etc/group` (15)
    Oct 12 10:33:20 nixos nscd[742]: 742 monitoring directory `/etc` (2)
    Oct 12 10:33:20 nixos nscd[742]: 742 monitored file `/etc/passwd` was moved into place, adding watch
    Oct 12 10:33:20 nixos nscd[742]: 742 ignored inotify event for `/etc/passwd` (file exists)
    Oct 12 10:33:20 nixos nscd[742]: 742 monitoring file `/etc/passwd` (16)
    Oct 12 10:33:20 nixos nscd[742]: 742 monitoring directory `/etc` (2)
    Oct 12 10:33:21 nixos nscd[742]: 742 monitored file `/etc/services` was moved into place, adding watch
    Oct 12 10:33:21 nixos nscd[742]: 742 monitored file `/etc/hosts` was moved into place, adding watch
    Oct 12 10:33:21 nixos polkitd[1657]: Reloading rules
    Oct 12 10:33:21 nixos polkitd[1657]: Collecting garbage unconditionally...
    Oct 12 10:33:21 nixos polkitd[1657]: Loading rules from directory /etc/polkit-1/rules.d
    Oct 12 10:33:21 nixos polkitd[1657]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
    Oct 12 10:33:21 nixos polkitd[1657]: Finished loading, compiling and executing 6 rules
    Oct 12 10:33:21 nixos polkitd[1657]: Reloading rules
    Oct 12 10:33:21 nixos polkitd[1657]: Collecting garbage unconditionally...
    Oct 12 10:33:21 nixos polkitd[1657]: Loading rules from directory /etc/polkit-1/rules.d
    Oct 12 10:33:21 nixos polkitd[1657]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
    Oct 12 10:33:21 nixos polkitd[1657]: Finished loading, compiling and executing 6 rules
    Oct 12 10:33:21 nixos gdm[804]: accountsservice: ActUserManager: sending user-changed signal for user hed
    Oct 12 10:33:21 nixos gdm[804]: accountsservice: ActUserManager: sent user-changed signal for user hed
    Oct 12 10:33:21 nixos gdm[804]: accountsservice: ActUserManager: updating user hed
    Oct 12 10:33:21 nixos gdm-autologin][808]: accountsservice: ActUserManager: sending user-changed signal for user hed
    Oct 12 10:33:21 nixos gdm-autologin][808]: accountsservice: ActUserManager: sent user-changed signal for user hed
    Oct 12 10:33:21 nixos gdm-autologin][808]: accountsservice: ActUserManager: updating user hed
    Oct 12 10:33:23 nixos systemd[1]: Reloading.
    Oct 12 10:33:24 nixos systemd-fstab-generator[1805]: Checking was requested for "store", but it is not a device.
    Oct 12 10:33:24 nixos systemd-fstab-generator[1805]: Checking was requested for "shared", but it is not a device.
    Oct 12 10:33:24 nixos systemd-fstab-generator[1805]: Checking was requested for "xchg", but it is not a device.
    Oct 12 10:33:24 nixos su[1812]: Successful su for hed by root
    Oct 12 10:33:24 nixos su[1812]: pam_unix(su:session): session opened for user hed by hed(uid=0)
    Oct 12 10:33:24 nixos systemd[813]: Reexecuting.
    Oct 12 10:33:25 nixos systemd[813]: Starting Run user-specific NixOS activation...
    Oct 12 10:33:25 nixos systemd[813]: nixos-activation.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Started Run user-specific NixOS activation.
    Oct 12 10:33:25 nixos su[1812]: pam_unix(su:session): session closed for user hed
    Oct 12 10:33:25 nixos gdm[804]: GDM finished, cleaning up...
    Oct 12 10:33:25 nixos gdm[804]: GdmSession: Closing session
    Oct 12 10:33:25 nixos gdm[804]: GdmSession: Stopping all conversations
    Oct 12 10:33:25 nixos gdm[804]: GdmSessionWorkerJob: Stopping job pid:808
    Oct 12 10:33:25 nixos gdm[804]: GdmCommon: sending signal 15 to process 808
    Oct 12 10:33:25 nixos gdm[804]: GdmSessionWorkerJob: Waiting on process 808
    Oct 12 10:33:25 nixos systemd[1]: Stopping X11 Server...
    Oct 12 10:33:25 nixos gdm-autologin][808]: GdmCommon: sending signal 15 to process 826
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Session is stable (running for >2 minutes).
    Oct 12 10:33:25 nixos systemd[813]: gnome-session-stable.timer: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Session is not yet stable (running for <2 minutes).
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Wayland Session (session: gnome).
    Oct 12 10:33:25 nixos systemd[813]: Stopped target Current graphical user session.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Session.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Wayland Session.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Session (session: gnome).
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Accessibility settings.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Color management.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Date & Time handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Maintenance of expirable data.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Keyboard handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Media keys handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Power management handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Printer notifications.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME RFKill handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Freedesktop screensaver handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Sharing handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Smartcard handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME Wacom handling.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME WWan management.
    Oct 12 10:33:25 nixos systemd[813]: Stopped target GNOME XSettings.
    Oct 12 10:33:25 nixos systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
    Oct 12 10:33:25 nixos systemd[1]: Reached target Local File Systems.
    Oct 12 10:33:25 nixos systemd[1]: Reached target Remote File Systems.
    Oct 12 10:33:25 nixos systemd[1]: Reached target All Network Interfaces (deprecated).
    Oct 12 10:33:25 nixos systemd[1]: Condition check resulted in Kernel Configuration File System being skipped.
    Oct 12 10:33:25 nixos systemd[1]: Condition check resulted in Rebuild Journal Catalog being skipped.
    Oct 12 10:33:25 nixos systemd[1]: Condition check resulted in Update is Completed being skipped.
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Accessibility settings...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Color management...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Date & Time handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Maintenance of expirable data...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Keyboard handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Media keys handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Power management handling...
    Oct 12 10:33:25 nixos .gsd-print-noti[1086]: Source ID 4 was not found when attempting to remove it
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Printer notifications...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME RFKill handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Freedesktop screensaver handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Sharing handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Smartcard handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME Wacom handling...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME WWan management...
    Oct 12 10:33:25 nixos systemd[813]: Stopping GNOME XSettings...
    Oct 12 10:33:25 nixos systemd[813]: gsd-a11y-settings.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Accessibility settings.
    Oct 12 10:33:25 nixos kernel: rfkill: input handler enabled
    Oct 12 10:33:25 nixos systemd[813]: gsd-color.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Color management.
    Oct 12 10:33:25 nixos systemd[813]: gsd-datetime.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Date & Time handling.
    Oct 12 10:33:25 nixos systemd[813]: gsd-housekeeping.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Maintenance of expirable data.
    Oct 12 10:33:25 nixos systemd[813]: gsd-print-notifications.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Printer notifications.
    Oct 12 10:33:25 nixos systemd[813]: gsd-rfkill.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME RFKill handling.
    Oct 12 10:33:25 nixos systemd[813]: gsd-screensaver-proxy.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Freedesktop screensaver handling.
    Oct 12 10:33:25 nixos systemd[813]: gsd-sharing.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Sharing handling.
    Oct 12 10:33:25 nixos systemd[813]: gsd-smartcard.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME Smartcard handling.
    Oct 12 10:33:25 nixos systemd[813]: gsd-wwan.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME WWan management.
    Oct 12 10:33:25 nixos systemd[813]: gnome-session-monitor.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped Monitor Session leader for GNOME Session.
    Oct 12 10:33:25 nixos systemd[813]: gsd-xsettings.service: Succeeded.
    Oct 12 10:33:25 nixos systemd[813]: Stopped GNOME XSettings.
    Oct 12 10:33:25 nixos gdm-autologin][808]: GdmCommon: process (pid:826) done (status:0)
    Oct 12 10:33:25 nixos gdm-autologin][808]: GdmSessionWorker: uninitializing PAM
    Oct 12 10:33:25 nixos gdm-autologin][808]: pam_unix(gdm-autologin:session): session closed for user hed
    Oct 12 10:33:25 nixos gdm-autologin][808]: GdmSessionWorker: jumping to VT 7
    Oct 12 10:33:25 nixos gdm-autologin][808]: GdmSessionWorker: state NONE
    Oct 12 10:33:25 nixos gdm-autologin][808]: Worker finished
    Oct 12 10:33:25 nixos systemd-logind[684]: Session 1 logged out. Waiting for processes to exit.
    Oct 12 10:33:25 nixos systemd[1]: session-1.scope: Succeeded.
    Oct 12 10:33:25 nixos systemd-logind[684]: Removed session 1.
    Oct 12 10:33:25 nixos systemd-udevd[392]: Network interface NamePolicy= disabled on kernel command line, ignoring.
    Oct 12 10:33:25 nixos gdm[804]: GdmCommon: process (pid:808) done (status:0)
    Oct 12 10:33:25 nixos gdm[804]: GdmSessionWorkerJob: SessionWorkerJob died
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: unmanage display
    Oct 12 10:33:25 nixos gdm[804]: GdmLocalDisplayFactory: display status changed: 0
    Oct 12 10:33:25 nixos gdm[804]: GdmLocalDisplayFactory: display status changed: 4
    Oct 12 10:33:25 nixos gdm[804]: GdmLocalDisplayFactory: enumerating seats from logind
    Oct 12 10:33:25 nixos gdm[804]: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
    Oct 12 10:33:25 nixos gdm[804]: GdmLocalDisplayFactory: Adding display on seat seat0
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: id: (null)
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: seat id: (null)
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: session class: greeter
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: initial: no
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: allow timed login: yes
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: local: yes
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: session type: wayland
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: seat id: seat0
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: initial: yes
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/11219920 to store
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: Managing display: /org/gnome/DisplayManager/Displays/11219920
    Oct 12 10:33:25 nixos gdm[804]: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/11219920
    Oct 12 10:33:25 nixos systemd-udevd[392]: /nix/store/cdv4ir8254bh6yq6g2qxgf2lvm0v9chk-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
    Oct 12 10:33:25 nixos systemd-udevd[392]: /nix/store/cdv4ir8254bh6yq6g2qxgf2lvm0v9chk-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
    Oct 12 10:33:25 nixos systemd-udevd[392]: /nix/store/cdv4ir8254bh6yq6g2qxgf2lvm0v9chk-udev-rules/84-nm-drivers.rules:10 Invalid value "/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/bash -c '/nix/store/qv79j3glsdmfhdzwjwa5ys3s7k0kary5-ethtool-5.2/bin/ethtool -i $1 | /nix/store/5pwj1q9zbs89xv9wlmp554p4fixz9im4-gnused-4.7/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}" for PROGRAM (char 142: invalid substitution type), ignoring, but please fix it.
    Oct 12 10:33:26 nixos systemd[813]: gsd-keyboard.service: Succeeded.
    Oct 12 10:33:26 nixos systemd[813]: Stopped GNOME Keyboard handling.
    Oct 12 10:33:26 nixos systemd[813]: gsd-power.service: Succeeded.
    Oct 12 10:33:26 nixos systemd[813]: Stopped GNOME Power management handling.
    Oct 12 10:33:26 nixos systemd[813]: gsd-wacom.service: Succeeded.
    Oct 12 10:33:26 nixos systemd[813]: Stopped GNOME Wacom handling.
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplay: Checking kernel command buffer loglevel=4 net.ifnames=0 init=/nix/store/i984dhl75npbf2kirnyylnfqb0sjwk1l-nixos-system-nixos-20.03.git.204ed3942b4/init regInfo=/nix/store/1xlrb27rzkqy15kd2ybl8z0g8v0ld8hg-closure-info/registration console=ttyS0,115200n8 console=tty0
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
    Oct 12 10:33:26 nixos gdm[804]: doing initial setup? no
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplay: prepare display
    Oct 12 10:33:26 nixos gdm[804]: GdmLocalDisplayFactory: display status changed: 1
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplay: finish display
    Oct 12 10:33:26 nixos gdm[804]: GLib: g_hash_table_foreach: assertion 'version == hash_table->version' failed
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplayStore: Clearing display store
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplayStore: Unreffing display: 0xab33d0
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplay: Disposing display
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/11219920
    Oct 12 10:33:26 nixos gdm[804]: GdmDisplayStore: Unreffing display: 0xab32e0
    Oct 12 10:33:26 nixos systemd[1]: display-manager.service: Succeeded.
    Oct 12 10:33:26 nixos systemd[1]: Starting X11 Server...
    Oct 12 10:33:26 nixos gdm[1831]: Enabling debugging
    Oct 12 10:33:26 nixos gdm[1831]: Changing user:group to gdm:gdm
    Oct 12 10:33:26 nixos systemd[1]: Started X11 Server.
    Oct 12 10:33:26 nixos gdm[1831]: Successfully connected to D-Bus
    Oct 12 10:33:26 nixos gdm[1831]: GdmManager: GDM starting to manage displays
    Oct 12 10:33:26 nixos gdm[1831]: GLib: posix_spawn avoided (fd close requested)
    Oct 12 10:33:26 nixos nixos[1672]: finished switching to system configuration /nix/store/lqswha7708f92cafjdmlfpclkw8rqica-nixos-system-nixos-20.03.git.b943338ea58
```
Edit: I patched nixos-rebuild so it would tag vms with the correct git tag (nixos-version consistently reporting the wrong version inside a VM made me doubt my sanity somewhat)
