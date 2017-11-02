From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing KDE audio dependency
Date: Thu, 02 Nov 2017 13:21:34 +0000
Message-ID: <31128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31128
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a new install I have audio but no means of controlling it. Hardware volume up/down buttons are unresponsive. Installing plasma-pa and rebooting gives me a panel icon but looks as follows when I interact with it:

![selection_006](https://user-images.githubusercontent.com/2401853/32327684-5672198c-bfcf-11e7-8d07-f970b7ae0f81.png)

Checking the multimedia system settings I see this:

![selection_008](https://user-images.githubusercontent.com/2401853/32327734-8a924836-bfcf-11e7-91b7-d16020dd3d3a.png)

### Steps to reproduce

I did a fresh install using a 17:03 live USB. My installed packages are:


    ~$ nix-env -q                                                
    amarok-2.8.0
    chromium-62.0.3202.75
    citrix-receiver-13.4.0
    cmake-cursesUI-3.9.4
    docker-17.10.0-ce
    docker-compose-1.15.0
    emacs-25.3
    gcc-wrapper-6.4.0
    ghc-8.0.2
    git-2.15.0
    gnumake-4.2.1
    keepass-2.37
    kmix-17.08.1
    libpqxx-4.0.1
    libreoffice-5.3.6.1
    msmtp-1.6.6
    ncurses-6.0-20170902
    notmuch-0.25
    offlineimap-7.1.2
    okular-17.08.1
    pandoc-1.19.2.4
    plasma-pa-5.11.1
    python3-3.5.3
    python3.5-jedi-0.9.0
    python3.6-elpy-1.9.0
    shutter-0.94
    stack-1.5.1
    texlive-combined-full-2016
    unzip-6.0

of which `plasma-pa`, `kmix` and `amarok` were all installed, rebooting after each, as attempts to pull in the missing dependency.

My `configuration.nix` is:


    # Edit this configuration file to define what should be installed on
    # your system.  Help is available in the configuration.nix(5) man page
    # and in the NixOS manual (accessible by running ‘nixos-help’).

    { config, pkgs, ... }:

    {
    imports =
        [ # Include the results of the hardware scan.
        ./hardware-configuration.nix
        ];

    # Use the GRUB 2 boot loader.
    boot.loader.grub.enable = true;
    boot.loader.grub.version = 2;
    # Define on which hard drive you want to install Grub.
    boot.loader.grub.device = "/dev/sda";
    # Point to the encrypted volume
    boot.initrd.luks.devices = [
        {
        name = "root";
        device = "/dev/sda3";
        preLVM = true;
        }
    ];


    # networking.hostName = "nixos"; # Define your hostname.
    networking.networkmanager.enable = true;  # Enables wireless support

    # Set your time zone.
    time.timeZone = "Europe/London";

    # List packages installed in system profile. To search by name, run:
    # $ nix-env -qaP | grep wget
    environment.systemPackages = with pkgs; [
        chromium
        plasma-nm
    ];

    # List services that you want to enable:

    # Enable the X11 windowing system.
    services.xserver.enable = true;
    services.xserver.synaptics.enable = true;
    services.xserver.layout = "gb";

    # Enable the KDE Desktop Environment.
    services.xserver.displayManager.sddm.enable = true;
    services.xserver.desktopManager.plasma5.enable = true;

    # Define user accounts. Don't forget to set a password with ‘passwd’.
    users.extraUsers.garry = {
        name = "Garry";
        group = "users";
        extraGroups = [
        "wheel" "disk" "audio" "video"
        "networkmanager" "systemd-journal"
        ];
        createHome = true;
        uid = 1000;
        home = "/home/garry";
        shell = "/run/current-system/sw/bin/bash";
    };

    users.extraUsers.euan = {
        name = "Euan";
        group = "users";
        extraGroups = [
        "disk" "audio" "video"
        "networkmanager" "systemd-journal"
        ];
        createHome = true;
        home = "/home/euan";
        shell = "/run/current-system/sw/bin/bash";
    };

    # Add some extra fonts
    fonts = {
        enableFontDir = true;
        enableGhostscriptFonts = true;
        fonts = with pkgs; [
        dejavu_fonts
        powerline-fonts
        source-code-pro
        source-sans-pro
        source-serif-pro
        ubuntu_font_family
        ];
    };

    # The NixOS release to be compatible with for stateful data such as databases.
    system.stateVersion = "17.09";

    }

## Technical details

* System: 17.03.1944.6233be812f (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1944.6233be812f"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31128
