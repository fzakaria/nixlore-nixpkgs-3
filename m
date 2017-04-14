From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List all the services enabled by default
Date: Fri, 14 Apr 2017 15:16:02 +0000
Message-ID: <24890.c294171840@nixpkgs.nixlore.dev>
In-Reply-To: <24890@nixpkgs.nixlore.dev>
References: <24890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24890#issuecomment-294171840
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "services"?

For `services.*.enable` there is almost 1-to-1 mapping with systemd services. You can check them in runtime:
```
systemctl -a --type service
```
Let's check, what is enabled in Nixos by default. We will write simple configuration:
```
$ cat empty.nix
{
  services.sshd.enable = true;
  users.users.danbst.isNormalUser = true;
  users.users.danbst.password = "1111";
}
```
and run it (I'm running on server, therefore headless):
```
$ QEMU_NET_OPTS="hostfwd=tcp::2222-:22" $(NIXOS_CONFIG=$PWD/empty.nix nixos-rebuild build-vm; echo ./result)/bin/run-nixos-vm -display none &
$ ssh -p 2222 danbst@localhost
```
I see following "services" enabled "by default" in NixOS:
```
  UNIT                      LOAD      ACTIVE   SUB     DESCRIPTION
  alsa-store.service        loaded    active   exited  Store Sound Card State
  audit.service             loaded    active   exited  Kernel Auditing
● auditd.service            not-found inactive dead    auditd.service
  cpufreq.service           loaded    inactive dead    CPU Frequency Governor Setup
  dbus.service              loaded    active   running D-Bus System Message Bus
  dhcpcd.service            loaded    active   running DHCP Client
● display-manager.service   not-found inactive dead    display-manager.service
  emergency.service         loaded    inactive dead    Emergency Shell
  firewall.service          loaded    active   exited  Firewall
  getty@tty1.service        loaded    active   running Getty on tty1
  kmod-static-nodes.service loaded    active   exited  Create list of required static device nodes for the current kernel
  network-local-commands.service loaded    active   exited  Extra networking commands.
  network-setup.service     loaded    active   exited  Networking Setup
  nix-daemon.service        loaded    inactive dead    Nix Daemon
  nscd.service              loaded    active   running Name Service Cache Daemon
● plymouth-quit-wait.service not-found inactive dead    plymouth-quit-wait.service
● plymouth-start.service    not-found inactive dead    plymouth-start.service
  rescue.service            loaded    inactive dead    Rescue Shell
  save-hwclock.service      loaded    inactive dead    Save Hardware Clock
  sshd.service              loaded    active   running SSH Daemon
● syslog.service            not-found inactive dead    syslog.service
  systemd-ask-password-console.service loaded    inactive dead    Dispatch Password Requests to Console
  systemd-ask-password-wall.service loaded    inactive dead    Forward Password Requests to Wall
  systemd-binfmt.service    loaded    inactive dead    Set Up Additional Binary Formats
  systemd-fsck-root.service loaded    inactive dead    File System Check on Root Device
● systemd-hwdb-update.service not-found inactive dead    systemd-hwdb-update.service
  systemd-initctl.service   loaded    inactive dead    /dev/initctl Compatibility Daemon
  systemd-journal-catalog-update.service loaded    active   exited  Rebuild Journal Catalog
  systemd-journal-flush.service loaded    active   exited  Flush Journal to Persistent Storage
  systemd-journald.service  loaded    active   running Journal Service
  systemd-logind.service    loaded    active   running Login Service
  systemd-modules-load.service loaded    active   exited  Load Kernel Modules
  systemd-random-seed.service loaded    active   exited  Load/Save Random Seed
  systemd-remount-fs.service loaded    active   exited  Remount Root and Kernel File Systems
  systemd-rfkill.service    loaded    inactive dead    Load/Save RF Kill Switch Status
  systemd-sysctl.service    loaded    active   exited  Apply Kernel Variables
● systemd-sysusers.service  not-found inactive dead    systemd-sysusers.service
  systemd-tmpfiles-clean.service loaded    inactive dead    Cleanup of Temporary Directories
  systemd-tmpfiles-setup-dev.service loaded    active   exited  Create Static Device Nodes in /dev
  systemd-tmpfiles-setup.service loaded    active   exited  Create Volatile Files and Directories
  systemd-udev-settle.service loaded    inactive dead    udev Wait for Complete Device Initialization
  systemd-udev-trigger.service loaded    active   exited  udev Coldplug all Devices
  systemd-udevd.service     loaded    active   running udev Kernel Device Manager
● systemd-update-done.service not-found inactive dead    systemd-update-done.service
  systemd-update-utmp.service loaded    active   exited  Update UTMP about System Boot/Shutdown
  systemd-user-sessions.service loaded    active   exited  Permit User Sessions
  systemd-vconsole-setup.service loaded    inactive dead    Setup Virtual Console
  user@1000.service         loaded    active   running User Manager for UID 1000

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.

48 loaded units listed.
To show all installed unit files use 'systemctl list-unit-files'.
```
Looks like some of those may be disabled. The mentioned `alsa-store`, `display-manager`, etc. Usually, this is matter of one import:
```
  imports = [
    <nixpkgs/nixos/modules/profiles/headless.nix>
  ];
```
(btw, as for me (17.03 69d9061908162b) the `headless.nix` profile doesn't disable `display-manager.service`, definitely a bug)
