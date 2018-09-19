From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_RUNTIME_DIR is not set
Date: Wed, 19 Sep 2018 17:31:08 +0000
Message-ID: <46826.c422890808@nixpkgs.nixlore.dev>
In-Reply-To: <46826@nixpkgs.nixlore.dev>
References: <46826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46826#issuecomment-422890808
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My entire `configuration.nix`:

```
{ config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  hardware.cpu.amd.updateMicrocode = true;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Latest kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Tmpfs stuff
  boot.tmpOnTmpfs = true;

  # Basic networking
  networking.hostName = "cryptbreaker";
  networking.interfaces.enp3s0.ipv4.addresses = [{
    address = "192.168.1.2"; prefixLength = 24;
  }];

  networking.defaultGateway = "192.168.1.1";
  networking.nameservers = [ "1.0.0.1" "8.8.8.8" "8.8.4.4" ];

  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
  };

  # Set your time zone.
  time.timeZone = "Atlantic/Canary";

  # List packages installed in system profile. To search by name, run:
  environment.systemPackages = with pkgs; [
    vim pmount ntfs3g libelf
  ];

  security.wrappers = {
    pmount.source = "${pkgs.pmount}/bin/pmount";
    pumount.source = "${pkgs.pmount}/bin/pumount";
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  programs.bash.enableCompletion = true;
  programs.gnupg.agent = { enable = true; enableSSHSupport = true; };

  # List services that you want to enable:

  # Enable parallel builds
  nix.buildCores = 0;

  # Disable build sandboxing
  nix.useSandbox = false;

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    openFirewall = true;
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  services.xserver.dpi = 163;

  # Keyboard config
  services.xserver.layout = "us,es";
  services.xserver.xkbVariant = "basic,basic";
  services.xserver.xkbOptions = "compose:sclk,grp:lctrl_lwin_toggle";

  # Pointer devices
  services.xserver.inputClassSections = [
    ''
      Identifier "ZA11"
      MatchProduct "Kingsis Peripherals ZOWIE Gaming mouse"
      MatchIsPointer "on"
      Option "AccelSpeed" "-0.25"
      Option "AccelProfile" "flat"
    ''

    ''
      Identifier "HUGE"
      MatchProduct "ELECOM TrackBall Mouse HUGE TrackBall"
      MatchIsPointer "on"
      Option "AccelSpeed" "0.2"
      Option "AccelProfile" "flat"
    ''
  ];

  services.xserver.videoDrivers = [ "amdgpu" "modesetting" ];
  services.xserver.libinput.enable = true;
  services.xserver.windowManager.default = "i3";
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.displayManager.sddm.autoLogin.enable = true;
  services.xserver.displayManager.sddm.autoLogin.relogin = false;
  services.xserver.displayManager.sddm.autoLogin.user = "chris";
  services.xserver.desktopManager.xterm.enable = false;
  services.xserver.desktopManager.default = "none";
  services.xserver.windowManager.i3.enable = true;
  services.xserver.windowManager.openbox.enable = true;

  services.xserver.desktopManager.wallpaper = {
    combineScreens = true;
    mode = "fill";
  };

  services.xserver.windowManager.i3.extraSessionCommands = ''
    ## Stop the sreen from turning itself off
    xset -dpms
    xset s off

    ## Set up cut buffer/clipboard sync
    ${pkgs.autocutsel}/bin/autocutsel -selection PRIMARY   -fork &!
    ${pkgs.autocutsel}/bin/autocutsel -selection CLIPBOARD -fork &!

    ## My eyes hurt!
    ${pkgs.redshift}/bin/redshift -l 28:-13 -t 5600:3400 -b 1.00:0.92 -m randr &!

    ## Numlock on
    ${pkgs.numlockx}/bin/numlockx on
  '';

  # Steam
  hardware.opengl.driSupport32Bit = true;
  hardware.pulseaudio.support32Bit = true;

  # Steam Link
  networking.firewall.allowedTCPPorts = [ 27036 27036 ];
  networking.firewall.allowedUDPPorts = [ 27031 27036 ];

  services.udev.packages = [ pkgs.android-udev-rules ];
  services.udev.extraRules = ''
    # Teensy stuff for Ergodox EZ flashing
    ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
    ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", MODE:="0666"
    KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", MODE:="0666"

    # Steam Controller
    SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666"
    KERNEL=="uinput", MODE="0660", GROUP="users", OPTIONS+="static_node=uinput"
    KERNEL=="hidraw*", ATTRS{idVendor}=="28de", MODE="0666"
    KERNEL=="hidraw*", KERNELS=="*28DE:*", MODE="0666"
    KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="05c4", MODE="0666"
    KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="0ba0", MODE="0666"
    KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="09cc", MODE="0666"
    KERNEL=="hidraw*", KERNELS=="*054C:05C4*", MODE="0666"
    KERNEL=="hidraw*", KERNELS=="*054C:09CC*", MODE="0666"
    KERNEL=="hidraw*", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="2009", MODE="0666"
    KERNEL=="hidraw*", KERNELS=="*057E:2009*", MODE="0666"
  '';

  # Misc
  services.bitlbee = {
    enable = true;
    plugins = [ pkgs.bitlbee-discord ];
  };

  services.plex = {
    enable = true;
    openFirewall = true;
  };
  users.users.plex.extraGroups = [ "users" ];

  hardware.u2f.enable = true;     # Yubikey hardware access
  services.emacs.enable = true;
  services.haveged.enable = true; # Entropy daemon
  services.pcscd.enable = true;   # Yubikey smartcard interface
  services.urxvtd.enable = true;

  # Profile sync daemon
  services.psd = {
    enable = true;
    users = [ "chris" ];
  };

  # Resilio Sync
  services.resilio = {
    deviceName = "Hydra";
    enable = true;
    enableWebUI = true;
    httpListenAddr = "127.0.0.1";
    useUpnp = true;
  };
  users.extraUsers.rslsync.extraGroups = [ "users" ];

  # Pulseaudio
  hardware.pulseaudio.enable = true;

  ## Fonts
  fonts.fonts = with pkgs; [
    iosevka # Apparently, Iosevka Term is broken
    terminus_font
    fira-code
    fira-code-symbols

    ## Fonts for symbols/emoji/kana/etc
    symbola
    noto-fonts-emoji
    ipafont
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  users.mutableUsers = false;
  users.extraUsers.chris =
  {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "rslsync" "libvirtd" "sway" ];
    hashedPassword = "$6$p4f9brmRq1bmf9U$DC3sUJdRFBzJyL5ZN7zPccsw7nGQlQILykJrNw1tUwWNeBWNL5qxqurfp4bmKuLO.NNDA2Hr8.PfkH3pxDE1H0";
    shell = pkgs.zsh;
    packages = with pkgs; [
      ## Basics
      atool
      bashInteractive
      entr
      ethtool
      fasd
      fd
      file
      fzf
      git
      git-crypt
      gitAndTools.hub
      google-cloud-sdk
      gparted
      hdparm
      htop
      i7z
      inotify-tools
      iperf
      lm_sensors
      neovim
      p7zip
      parted
      pwgen
      ripgrep
      sshfs
      # tarsnap
      tmux
      tree
      unzip
      wget
      xclip
      zip

      # Crypto
      cryptsetup
      gnupg
      gopass
      openssl
      pass
      yubikey-manager
      yubioath-desktop

      ## Desktop
      anki
      conky
      dunst
      galculator
      libnotify
      libreoffice-still
      pinentry
      ranger
      rofi
      rofi-pass
      xdotool
      xorg.xdpyinfo
      xorg.xev
      xorg.xkill
      xorg.xwininfo


      # Performance
      stress-ng
      cpufrequtils
      watch

      ## Web
      deluge
      firefox-beta-bin

      ## Media
      beets
      calibre
      feh
      ffmpeg-full
      gimp
      llpp
      moc
      mpv
      obs-studio
      pandoc
      pavucontrol
      playerctl
      pngquant
      ponymix
      pulsemixer
      scrot
      spotify
      sxiv
      texlive.combined.scheme-full
      youtube-dl

      ## Games
      wineStaging
      (winetricks.override { wine = wineStaging; })

      # (dwarf-fortress.override { enableDFHack = true; })
      (factorio.override { username = "foo"; password = "bar"; })

      # For steam tenfoot session
      steam
      steam-run-native
      tint2

      ## Chat/IM
      weechat
      slack
      discord
      oysttyer

      ## Spelling
      aspell
      aspellDicts.es
      aspellDicts.en

      ## Email
      afew
      alot
      isync
      msmtp
      notmuch
      notmuch-addrlookup
      w3m

      ## Development
      erlang
      tealdeer
      androidsdk
      bind
      clang
      direnv
      elixir
      gist
      gnumake
      jq
      jre
      mkpasswd
      mosh
      ncurses.dev # incocmp/tic/etc
      nmap
      shellcheck
      teensy-loader-cli
      vault

      ## Nix tools
      nix-index
      nix-prefetch-scripts
      nixops
      patchelf
    ];
  };

  # This value determines the NixOS release with which your system is to be
  # compatible, in order to avoid breaking some software such as database
  # servers. You should change this only after NixOS release notes say you
  # should.
  system.stateVersion = "18.03"; # Did you read the comment?

}
```
