From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 10 Apr 2017 13:50:18 +0000
Message-ID: <24711.c292954925@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-292954925
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh This did not work for me, but thanks. 

Check this out. When I try only Nvidia, I get this X.0.log
```

[     5.858] 
X.Org X Server 1.19.2
Release Date: 2017-03-02
[     5.859] X Protocol Version 11, Revision 0
[     5.859] Build Operating System: Linux 4.4.23 x86_64 
[     5.859] Current Operating System: Linux nixos 4.9.20 #1-NixOS SMP Fri Mar 31 08:32:02 UTC 2017 x86_64
[     5.859] Kernel command line: initrd=\efi\nixos\60mb0r0k55lvmv9nl962w9yxcr355rz0-initrd-initrd.efi systemConfig=/nix/store/0w4qhs2dya5xn3xk57ki9b0fn39aiw9m-nixos-system-nixos-17.03.889.9626bc7db7 init=/nix/store/0w4qhs2dya5xn3xk57ki9b0fn39aiw9m-nixos-system-nixos-17.03.889.9626bc7db7/init loglevel=4
[     5.859] Build Date: 28 March 2017  05:09:44PM
[     5.859]  
[     5.859] Current version of pixman: 0.34.0
[     5.859] 	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
[     5.859] Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[     5.859] (++) Log file: "/var/log/X.0.log", Time: Mon Apr 10 09:40:40 2017
[     5.859] (++) Using config file: "/nix/store/yrhn5816cg4wg25chypbkxi3jci43wnl-xserver.conf"
[     5.859] (==) Using config directory: "/etc/X11/xorg.conf.d"
[     5.859] (==) Using system config directory "/nix/store/1ip8hpx44ykz41iasj85a3k5mn0kds4z-xorg-server-1.19.2/share/X11/xorg.conf.d"
[     5.859] (==) ServerLayout "Layout[all]"
[     5.859] (**) |-->Screen "Screen-nvidia[0]" (0)
[     5.859] (**) |   |-->Monitor "Monitor[0]"
[     5.859] (**) |   |-->Device "Device-nvidia[0]"
[     5.859] (**) Option "DontZap" "on"
[     5.859] (**) Option "AllowMouseOpenFail" "on"
[     5.859] (==) Automatically adding devices
[     5.859] (==) Automatically enabling devices
[     5.859] (==) Automatically adding GPU devices
[     5.859] (==) Max clients allowed: 256, resource mask: 0x1fffff
[     5.859] (**) FontPath set to:
	/nix/store/ccflwlmi1mx9pfv3qvcwj0pvnxrp0kwj-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
	/nix/store/fr1bnjvggilig02gf5daxps0kn7fvipa-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
	/nix/store/ssfdhq38yyixk0r72h33kispvndbifz0-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
	/nix/store/9i280kpk0vjczh4bp1xiw5zabbpn13fr-font-misc-misc-1.1.2/lib/X11/fonts/misc,
	/nix/store/y5628x70lqzij6rbb45rkkdkwp8apqxn-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
	/nix/store/m142r389f526l925y2fhcppy9pyi62aw-unifont-9.0.06/share/fonts,
	/nix/store/0b227hx2rqd858c42gp9xr800dnjyw3s-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
	/nix/store/jrah29bpqhg7rlsyv1m6nqc4c0sagnz6-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
[     5.859] (**) ModulePath set to "/nix/store/aby36licicp421dy2932wbiq327yddr7-nvidia-x11-375.39-4.9.20-bin/lib/xorg/modules,/nix/store/aby36licicp421dy2932wbiq327yddr7-nvidia-x11-375.39-4.9.20-bin/lib/xorg/modules/drivers,/nix/store/aby36licicp421dy2932wbiq327yddr7-nvidia-x11-375.39-4.9.20-bin/lib/xorg/modules/extensions,/nix/store/1ip8hpx44ykz41iasj85a3k5mn0kds4z-xorg-server-1.19.2/lib/xorg/modules,/nix/store/1ip8hpx44ykz41iasj85a3k5mn0kds4z-xorg-server-1.19.2/lib/xorg/modules/drivers,/nix/store/1ip8hpx44ykz41iasj85a3k5mn0kds4z-xorg-server-1.19.2/lib/xorg/modules/extensions,/nix/store/y49060ra1zzv6ji3950akj5by26ss6g3-xf86-input-evdev-2.10.5/lib/xorg/modules/input,/nix/store/x8f8mjhjcj701g7lkh6x59ykzkw7q1aj-xf86-input-libinput-0.23.0/lib/xorg/modules/input"
[     5.859] (II) The server relies on udev to provide the list of input devices.
	If no devices become available, reconfigure udev or disable AutoAddDevices.
[     5.859] (II) Loader magic: 0x81ad60
[     5.859] (II) Module ABI versions:
[     5.859] 	X.Org ANSI C Emulation: 0.4
[     5.859] 	X.Org Video Driver: 23.0
[     5.859] 	X.Org XInput driver : 24.1
[     5.859] 	X.Org Server Extension : 10.0
[     5.860] (++) using VT number 7

[     5.860] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[     5.860] (II) xfree86: Adding drm device (/dev/dri/card0)
[     5.860] (II) xfree86: Adding drm device (/dev/dri/card1)
[     5.880] (--) PCI:*(0:0:2:0) 8086:191b:1043:1d3d rev 6, Mem @ 0xdd000000/16777216, 0xb0000000/268435456, I/O @ 0x0000f000/64, BIOS @ 0x????????/131072
[     5.880] (--) PCI: (0:1:0:0) 10de:139b:1043:1d3d rev 162, Mem @ 0xde000000/16777216, 0xc0000000/268435456, 0xd0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
[     5.880] (II) Open ACPI successful (/var/run/acpid.socket)
[     5.880] (II) "glx" will be loaded by default.
[     5.880] (II) LoadModule: "glx"
[     5.880] (II) Loading /nix/store/aby36licicp421dy2932wbiq327yddr7-nvidia-x11-375.39-4.9.20-bin/lib/xorg/modules/extensions/libglx.so
[     5.884] (II) Module glx: vendor="NVIDIA Corporation"
[     5.884] 	compiled for 4.0.2, module version = 1.0.0
[     5.884] 	Module class: X.Org Server Extension
[     5.884] (II) NVIDIA GLX Module  375.39  Tue Jan 31 19:37:12 PST 2017
[     5.885] (II) LoadModule: "nvidia"
[     5.885] (II) Loading /nix/store/aby36licicp421dy2932wbiq327yddr7-nvidia-x11-375.39-4.9.20-bin/lib/xorg/modules/drivers/nvidia_drv.so
[     5.885] (II) Module nvidia: vendor="NVIDIA Corporation"
[     5.885] 	compiled for 4.0.2, module version = 1.0.0
[     5.885] 	Module class: X.Org Video Driver
[     5.885] (II) NVIDIA dlloader X Driver  375.39  Tue Jan 31 19:13:22 PST 2017
[     5.885] (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
[     5.885] (EE) No devices detected.
[     5.885] (EE) 
Fatal server error:
[     5.885] (EE) no screens found(EE) 
[     5.885] (EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
[     5.885] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[     5.885] (EE) 
[     5.934] (EE) Server terminated with error (1). Closing log file.

```

And here is my configuration.nix

```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;

  # Select internationalisation properties.
  i18n = {
     consoleFont = "Lat2-Terminus16";
     consoleKeyMap = "us";
     defaultLocale = "en_US.UTF-8";
   };
  # Blacklist nouveau
  boot.extraModprobeConfig = "install nouveau /run/current-system/sw/bin/false";

  # Set your time zone.
  time.timeZone = "America/New_York";

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  # environment.systemPackages = with pkgs; [
  #   wget
  # ];

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  # services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";
  # hardware.bumblebee.enable = true;
  # hardware.bumblebee.connectDisplay = true;
  services.xserver = {
	enable = true;
	layout = "us";
	xkbOptions = "eurosign:e";
	monitorSection = ''
		Modeline "1920x1080_60.00"  146.25  1680 1784 1960 2240  1050 1053 1059 1089 -hsync +vsync
	'';
	deviceSection = ''
		Option "ModeValidation" "AllowNonEdidModes"
	'';
	    videoDrivers = [ "nvidia" ];
  };
  # Nvidia
  # services.xserver.videoDrivers = [ "intel" "nvidia" ];
  hardware.opengl.driSupport32Bit = true;
  nixpkgs.config.allowUnfree = true;
  # hardware.bumblebee.driver = "nvidia";
  # workaround for using NVIDIA Optimus without Bumblebee  
  # services.xserver.displayManager.sddm.setupScript = ''
	 # xrandr --setprovideroutputsource modesetting NVIDIA-0
	 # xrandr --auto
  	 # '';
  # Touchpad
  # services.xserver.synaptics.enable = true;
  # Enable the Desktop Environment.
  # services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  # services.xserver.displayManager.gdm.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.extraUsers.vandelsand = {
     isNormalUser = true;
     home = "/home/vandelsand";
     description = "vandelsand";
     extraGroups = [ "wheel" "networkmanager" ];
     uid = 1000;
   };

  # The NixOS release to be compatible with for stateful data such as databases.
  system.stateVersion = "17.03";
}
```

Why can't X work with Nvidia? There is a disconnect somewhere... Nvidia isn't able to find the screen. This is a small issue... But I can't fix it.
