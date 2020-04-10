From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.09] Unable to start kodi on aarch64 (rasbpberry pi 4)
Date: Fri, 10 Apr 2020 02:42:53 +0000
Message-ID: <84872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84872
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm unable to launch kodi on raspberry pi 4 (aarch64).

**To Reproduce**
/etc/nixos/configuration.nix
```
{ config, pkgs, ... }:

{
	# Enable Raspberry Pi non free firmware blobs
	hardware.enableRedistributableFirmware = true;

	fileSystems = {
		"/" = {
			device = "/dev/disk/by-label/NIXOS_SD";
			fsType = "ext4";
		};
		"/boot/firmware" = {
			device = "/dev/disk/by-label/FIRMWARE";
			fsType = "vfat";
		};
	};
	swapDevices = [{
		device = "/swap";
		size = 1024;
	}];

	# Use the extlinux boot loader. (NixOS wants to enable GRUB by default)
	boot.loader.grub.enable = false;
	# Enables the generation of /boot/extlinux/extlinux.conf
	boot.loader.generic-extlinux-compatible.enable = true;

	boot.kernelPackages = pkgs.linuxPackages_latest;

	# Enable wireless networking
	networking.wireless.enable = false;
	# Networking configuration
	networking.useDHCP = false;
	networking.interfaces.eth0.useDHCP = true;
	# networking.interfaces.wlan0.useDHCP = true;
	networking.hostName = "rspbpi3b-hydrogen";

 	i18n = {
		 consoleKeyMap = "de";
		 defaultLocale = "en_GB.UTF-8";
	 };

	time.timeZone = "Europe/Berlin";

	users.users.asbachb = {
		isNormalUser = true;
		extraGroups = [ "wheel" ];
	};

 	services.openssh.enable = true;

	# Firewall.
	networking.firewall.allowedTCPPorts = [ 22 ];
	networking.firewall.allowedUDPPorts = [ ];

	services.xserver.desktopManager.kodi.enable = true;	

	# This value determines the NixOS release with which your system is to be
	# compatible, in order to avoid breaking some software such as database
	# servers. You should change this only after NixOS release notes say you
	# should.
	system.stateVersion = "19.09"; # Did you read the comment?
}
```

```
[asbachb@rspbpi3b-hydrogen:~]$ kodi
ERROR: Unable to create GUI. Exiting

[asbachb@rspbpi3b-hydrogen:~]$ kodi --standanlone
ERROR: Unable to create GUI. Exiting

[asbachb@rspbpi3b-hydrogen:~]$ kodi-standalone 
which: no start-pulseaudio-x11 in (/nix/store/qzd5pvrv3a15p0sd8h4n9ljzvp3s54la-python-2.7.17/bin:/nix/store/a7acz8qqk75d3jm5qkqk9yvm45nyc5fy-glxinfo-8.4.0/bin:/nix/store/xy7ylyygynz5ig7p8m9syk7h9swyxwsg-xdpyinfo-1.3.2/bin:/home/asbachb/bin:/run/wrappers/bin:/home/asbachb/.nix-profile/bin:/etc/profiles/per-user/asbachb/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
which: no pulse-session in (/nix/store/qzd5pvrv3a15p0sd8h4n9ljzvp3s54la-python-2.7.17/bin:/nix/store/a7acz8qqk75d3jm5qkqk9yvm45nyc5fy-glxinfo-8.4.0/bin:/nix/store/xy7ylyygynz5ig7p8m9syk7h9swyxwsg-xdpyinfo-1.3.2/bin:/home/asbachb/bin:/run/wrappers/bin:/home/asbachb/.nix-profile/bin:/etc/profiles/per-user/asbachb/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
ERROR: Unable to create GUI. Exiting
ERROR: Unable to create GUI. Exiting
ERROR: Unable to create GUI. Exiting
/nix/store/g7910ma2kfbnj2y5s555l0cl1w86f5sx-kodi-18.4/bin/kodi --standalone  has exited in an unclean state 3 times in the last 4 seconds.
Something is probably wrong
```

**Expected behavior**
Kodi should start.

**Screenshots**
-

**Additional context**
-

**Metadata**
```
[asbachb@rspbpi3b-hydrogen:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.13, NixOS, 19.09.1936.e6391b4389e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1936.e6391b4389e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kodi
# a list of nixos modules affected by the problem
module: kodi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84872
