From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network manager on KDE: can't configure network
Date: Tue, 26 Feb 2019 14:23:10 +0000
Message-ID: <56410.c467456957@nixpkgs.nixlore.dev>
In-Reply-To: <56410@nixpkgs.nixlore.dev>
References: <56410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56410#issuecomment-467456957
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is of interest, here is my full configuration:

    { config, pkgs, ... }:
      let python2-with-my-packages = pkgs.python2;
      python3-with-my-packages = pkgs.python3.withPackages my-python-packages;
    in
    {
      imports = [
        ./hardware-configuration.nix
      ];
    
      boot.supportedFilesystems = [ "zfs" ];
      boot.zfs.enableUnstable = true;
      
      # Use the systemd-boot EFI boot loader.
      # boot.loader.systemd-boot.enable = true;
      boot.loader = {
        efi = {
          canTouchEfiVariables = true;
          efiSysMountPoint = "/boot/EFI"; # ← use the same mount point here.
        };
        grub = {
          efiSupport = true;
          device = "nodev";
          useOSProber = true;
        };
      };
    
      networking.hostName = "myhostname"; # Define your hostname.
      networking.hostId = "abcdef01";
      # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
      # Enable network manager
      networking.networkmanager.enable = true;
    
      # Select internationalisation properties.
      i18n = {
        consoleFont = "Lat2-Terminus16";
        consoleKeyMap = "fr";
        defaultLocale = "fr_FR.UTF-8";
      };
    
      # Set your time zone.
      time.timeZone = "Europe/Paris";
      # journalctl -eu systemd-timesyncd.service
      networking.timeServers = [
        "ntp.myplace.fr"
      ];
    
      environment.systemPackages = with pkgs; [
        wget nox vim gitAndTools.gitFull firefox numlockx psmisc socat texlive.combined.scheme-full
        libreoffice-fresh
        auctex ntp okular
        qemu OVMF-CSM.fd # https://www.linux-kvm.org/page/Migration
        nix-index tree pastebinit signal-desktop libnotify ark
        python2-with-my-packages
        python3-with-my-packages
        owncloud-client source-code-pro emacs blender spectacle youtube-dl
        sage
        jupyter
        thunderbird unzip gparted zip ispell
        imagemagick
        gwenview
        chromium
        gnumake
        vlc
        htop
        jre8
        gdb
      ];
      nixpkgs.config.allowUnfree = true;
      fonts.fonts = [ pkgs.corefonts ];
      # Emacs
      services.emacs.defaultEditor = true;	
      services.emacs.enable = true;	 
      
      # Some programs need SUID wrappers, can be configured further or are
      # started in user sessions.
      programs.bash.enableCompletion = true;
      # programs.mtr.enable = true;
      programs.gnupg.agent = { enable = true; enableSSHSupport = true; };
    
      # List services that you want to enable:
    
      # Enable the OpenSSH daemon.
      services.openssh.enable = true;
    
      # Open ports in the firewall.
      networking.firewall.allowedTCPPorts = [ 22 7777 ];
      networking.firewall.allowedUDPPorts = [ 22 7777 ];
      # Or disable the firewall altogether.
      # networking.firewall.enable = false;
    
      # Enable CUPS to print documents.
      services.printing.enable = true;
      services.avahi.enable = true;
      services.avahi.nssmdns = true;
    
      # Enable sound.
      sound.enable = true;
      hardware.pulseaudio.enable = true;
    
      # Enable the X11 windowing system.
      services.xserver.enable = true;
      services.xserver.layout = "fr";
      services.xserver.xkbVariant = "oss";
      services.xserver.xkbOptions = "ctrl:swapcaps,terminate:ctrl_alt_bksp";
    
      # Enable touchpad support.
      # services.xserver.libinput.enable = true;
    
      # Enable the KDE Desktop Environment.
      services.xserver.displayManager.sddm.enable = true;
      services.xserver.displayManager.sddm.autoNumlock = true;
      services.xserver.desktopManager.plasma5.enable = true;
    
      # Define a user account. Don't forget to set a password with ‘passwd’.
      users.extraUsers.myuser = {
        isNormalUser = true;
        uid = 1000;
        openssh.authorizedKeys.keys = [ "ssh-rsa mykey..." ];
        extraGroups = ["wheel" "networkmanager"];
      };
    
      # Bashrc-like
      environment.shellAliases = {
        nbt = "sudo nixos-rebuild test";
        nbb = "sudo nixos-rebuild boot";
        nb  = "sudo nixos-rebuild switch";
        ne  = "sudo emacs /etc/nixos/configuration.nix";
        e   = "emacseditor";
      };
    
      # Power management
      powerManagement.cpuFreqGovernor = "performance";
      
      # This value determines the NixOS release with which your system is to be
      # compatible, in order to avoid breaking some software such as database
      # servers. You should change this only after NixOS release notes say you
      # should.
      system.stateVersion = "18.03"; # Did you read the comment?
    
    }
