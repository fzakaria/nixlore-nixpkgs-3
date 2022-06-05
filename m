From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Sun, 05 Jun 2022 17:19:51 +0000
Message-ID: <82609.c1146851769@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-1146851769
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

@Icy-Thought do you mind seeing if I have a package missing, here is my config because I still get the same failure:

error -v:
```
Creating menus...
/nix/store/gdidsw4jpp8jqpwd9d8wiwamz5ngh0kz-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:225: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)            # GTK3: Deprecated, no replacement!
- Razer Mouse Dock
- Razer Viper Ultimate (Wireless)
Finished setting up applet.

(.polychromatic-tray-applet-wrapped:122299): Gdk-CRITICAL **: 10:21:06.007: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed
```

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

  # Brtfs subvolume options:
  fileSystems = {
    "/home".options = ["compress-force=zstd,ssd"];
    "/nix".options = ["compress-force=zstd,ssd,noatime" ];
    "/var/log".options = ["compress-force=zstd,ssd,noatime" ];
    "/etc".options = ["compress-force=zstd,ssd,noatime" ];
    "/root".options = ["compress-force=zstd,ssd,noatime"];
  };

  #boot.extraModprobeConfig = ''hid-playstation'';

  # Brtfs nixos options
  services.btrfs = {
    autoScrub = {
      enable = true;
      interval = "weekly";
      fileSystems = [ "/" ];
    };
  };

  # Options for the bootloader, currently using grub with menuentries for arch and windows:

  # Use the systemd-boot EFI boot loader.
  # boot.loader.systemd-boot.enable = true;
  # boot.loader.efi.canTouchEfiVariables = true;

  boot.loader = {
    #systemd-boot.enable = false;
    grub = {
      enable = true;
      copyKernels = true;
      efiSupport = true;
      devices = ["nodev"];
      version = 2;
      extraEntries = ''
        menuentry 'Arch Linux (on /dev/nvme1n1p3)' --class gnu-linux --class gnu --class os $menuentry_id_option 'osprober-gnulinux-/boot/vmlinuz-linux--ab300c2c-d7f8-4395-a8aa-27f8215394ae' {
                insmod part_gpt
                insmod ext2
                search --no-floppy --fs-uuid --set=root ab300c2c-d7f8-4395-a8aa-27f8215394ae
                linux /boot/vmlinuz-linux root=UUID=ab300c2c-d7f8-4395-a8aa-27f8215394ae rw loglevel=3 quiet rd.driver.blacklist=nouveau nvidia-drm.modeset=1
                initrd /boot/amd-ucode.img /boot/initramfs-linux.img
        }
        menuentry 'Windows Boot Manager (on /dev/nvme0n1p1)' --class windows --class os $menuentry_id_option 'osprober-efi-4E34-3A1B' {
                insmod part_gpt
                insmod fat
                search --no-floppy --fs-uuid --set=root 4E34-3A1B
                chainloader /efi/Microsoft/Boot/bootmgfw.efi
        }
      '';
    };
    efi.efiSysMountPoint = "/boot";
    efi.canTouchEfiVariables = true;
  };

  # Linux Kernel to use:
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  #networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";
  networking.nameservers = ["192.168.4.151"];
  networking.networkmanager.dns = "none";

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
  # Per-interface useDHCP will be mandatory in the future, so this generated config
  # replicates the default behaviour.
  networking.useDHCP = false;
  #networking.interfaces.enp38s0.useDHCP = true;
  #networking.interfaces.wlan0.useDHCP = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  };

  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true;


  hardware.openrazer = {
   enable = true;
   users =[ "jrgiacone" ] ;
  };


  # Video Driver options: nvidia

   hardware = {
     opengl.enable = true;
     nvidia.nvidiaSettings = true;
     #nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
     nvidia.powerManagement.enable = true;
     #nvidia.modesetting.enable = true;
   };

  services = {
    fstrim.enable = true;
    xserver = {
      enable = true;
      videoDrivers = [ "nvidia" ];
      displayManager = {
        #sddm.enable = true;
        startx.enable = true;
        defaultSession = "none+xmonad";
      };
      #desktopManager.plasma5.enable = true;
      windowManager = {
        xmonad.enable = true;
        xmonad.enableContribAndExtras = true;
      };
    };
  };

  # programs.sway = {
  #   enable = true;
  #   wrapperFeatures.gtk = true; # so that gtk works properly
  #   extraPackages = with pkgs; [
  #     swaylock
  #     swayidle
  #     wl-clipboard
  #     mako # notification daemon
  #     alacritty # Alacritty is the default terminal in the config
  #     dmenu # Dmenu is the default in the config but i recommend wofi since its wayland native
  #   ];
  # };

  # Configure keymap in X11
  services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  #sound.enable = true;
  #hardware.pulseaudio.enable = true;

  #hardware.bluetooth.enable = true;

  # rtkit is optional but recommended
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  services.xserver.libinput.mouse.accelProfile = "flat";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.jrgiacone = {
    isNormalUser = true;
    extraGroups = [ "wheel" "plugdev" "networkmanager" ]; # Enable ‘sudo’ for the user.
  };

  programs.dconf.enable = true;

  nixpkgs.config.packageOverrides = pkgs: {
    nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
      inherit pkgs;
    };
  };

  # Steam options:
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;
  hardware.opengl.driSupport32Bit = true;
  programs.gamemode.enable = true;

  nixpkgs.config.allowUnfree = true;
  nix.extraOptions = '' experimental-features = nix-command '';

  nix.autoOptimiseStore = true;

  fonts.fonts = with pkgs; [
    font-awesome
  ];
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [

    # GUI Apps:
    keepassxc
    firefox
    #bottles
    #heroic
    nur.repos.wolfangaukang.heroic
    nur.repos.wolfangaukang.gogdl
    #spotify
    chromium
    discord
    vscode
    pavucontrol
    easyeffects
    (pkgs.libsForQt5.callPackage /etc/nixos/polychromatic.nix { inherit (pkgs) meson wrapGAppsHook; })

    # TUI Apps:
    nvtop-nvidia
    ncspot
    htop
    vifm
    ncdu

    # Terminals:
    alacritty

    # Development:
    git
    gh
    #python37

    # Tools:
    udiskie
    playerctl
    neofetch
    neovim
    vim
    unzip
    wget
    efibootmgr
    xdotool
    vulkan-loader
    mangohud
    libsecret
    libgnome-keyring
    imagemagick

    # Window Manager Essentials:
    xmobar
    dmenu
    rofi
    trayer
    picom
    nitrogen
    dunst
    libnotify
    networkmanagerapplet
    hicolor-icon-theme

    # Gaming Test
    #wineWowPackages.staging
    wine
    winetricks
    wine-staging

  ];

  #services.flatpak.enable = true;
  #xdg.portal.enable = true;


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "21.11"; # Did you read the comment?
```
