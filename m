From: "steventlamb" <steventlamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager fails to start due to dbus permission issue
Date: Thu, 16 Oct 2014 01:35:52 +0000
Message-ID: <4546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4546
X-GitHub-Login: steventlamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, running NixOS 14.04. Trying to install NetworkManager and nm-applet to manage my wireless. My wireless hardware is detected without a problem, but NetworkManager fails to start after installation.

Config:
``` nix
{ config, pkgs, ... }:

{
  imports =
    [ ./hardware-configuration.nix ];

  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";

  environment.systemPackages = with pkgs; [
    curl wget python
    busybox emacs git firefox redshift xscreensaver
    trayer dmenu haskellPackages.xmobar terminator
    networkmanagerapplet
  ];

  i18n.consoleFont = "lat9w-16";
  i18n.consoleKeyMap = "us";
  i18n.defaultLocale = "en_US.UTF-8";

  networking.hostName = "euwe";

  services.openssh.enable = true;

  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.xkbOptions = "ctrl:nocaps";

  services.xserver.synaptics.enable = true;
  services.xserver.synaptics.twoFingerScroll = true;

  services.xserver.windowManager.xmonad.enable = true;
  services.xserver.windowManager.xmonad.enableContribAndExtras = true;
  services.xserver.windowManager.default = "xmonad";
  services.xserver.desktopManager.default = "none";

  # TODO: this might be more trouble than it's worth, as declarative
  # user config is incomplete in nix at this time.
  users.extraUsers.steve = {
    name = "steve";
    group = "users";
    uid = 1000;
    createHome = true;
    home = "/home/steve";
    useDefaultShell = true;
    extraGroups = ["wheel"];
  };

  networking.networkmanager.enable = true;
  networking.enableIPv6 = false;
}

```
Here's what happens when I try to build the system:
``` shell
[root@euwe:/home/steve]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
stopping the following units: dhcpcd.service, local-fs.target, network-interfaces.target, remote-fs.target, systemd-modules-load.service, wpa_supplicant.service
activating the configuration...
setting up /etc...
removing obsolete symlink ‘/etc/dhcpcd.exit-hook’...
restarting the following units: polkit.service
starting the following units: bluetooth.target, default.target, getty.target, graphical.target, ip-up.target, local-fs.target, multi-user.target, network-interfaces.target, network.target, paths.target, remote-fs.target, slices.target, sockets.target, sound.target, swap.target, systemd-modules-load.service, timers.target, wpa_supplicant.service
warning: the following units failed: NetworkManager.service

● NetworkManager.service - Network Manager
   Loaded: loaded (/nix/store/m5fxkgi0mny3gghi3zip5ryq93vls31x-network-manager-0.9.8.8/etc/systemd/system/NetworkManager.service)
   Active: failed (Result: exit-code) since Thu 2014-10-16 03:26:10 CEST; 90ms ago
  Process: 3331 ExecStart=/nix/store/m5fxkgi0mny3gghi3zip5ryq93vls31x-network-manager-0.9.8.8/sbin/NetworkManager --no-daemon (code=exited, status=1/FAILURE)
 Main PID: 3331 (code=exited, status=1/FAILURE)

Oct 16 03:26:10 euwe NetworkManager[3331]: <error> [1413422770.178862] [nm-dbus-manager.c:332] nm_dbus_manager_start_service(): Could not acquire the NetworkManager service.
                                             Error: 'Connection ":1.25" is not allowed to own the service "org.freedesktop.NetworkManager" due to security policies in the configuration file'
Oct 16 03:26:10 euwe NetworkManager[3331]: <error> [1413422770.179091] [main.c:592] main(): failed to start the dbus service.
Oct 16 03:26:10 euwe systemd[1]: NetworkManager.service: main process exited, code=exited, status=1/FAILURE
Oct 16 03:26:10 euwe systemd[1]: Failed to start Network Manager.
Oct 16 03:26:10 euwe systemd[1]: Unit NetworkManager.service entered failed state.

[root@euwe:/home/steve]# 
```
Any guidance would be appreciated. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4546
