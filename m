From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sat, 01 Oct 2016 17:06:36 +0000
Message-ID: <19134.c250923886@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250923886
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### i3

configuration.nix
```
{ config, pkgs, ... }:


{
  imports =
    [
      <nixos/modules/installer/scan/not-detected.nix>
    ];
  nix.maxJobs = 4;

  nix.useSandbox = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # gtk 2
    geany
    # gtk 3
    gnome3.gedit
    # kde 4
    kde4.kate
    # kde 5 + pyqt5
    qutebrowser
    tree
  ];

  users.extraUsers.alice = {
    createHome = true;
    home = "/home/alice";
    description = "Alice";
    extraGroups = [ "wheel" ];
    isSystemUser = false;
    useDefaultShell = true;
    password = "alice";
  };

  hardware.enableAllFirmware = true;

  sound.enable = false;

  # Select internationalisation properties.
  i18n = {
    consoleFont = "lat9w-16";
    consoleKeyMap = "jp106";
    defaultLocale = "en_US.UTF-8";
  };

  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ anthy hangul ];
  };

  services.xserver = {
    enable = true;
    layout = "jp";
    videoDrivers = ["intel"];

    desktopManager.default = "none";
    desktopManager.xterm.enable = false;
    displayManager.slim.enable = true;
    windowManager.default = "i3";
    windowManager.i3.enable = true;
  };

  time.timeZone = "Asia/Tokyo";

}
```
command:
```
nixos-rebuild build-vm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/6c34d85.tar.gz -I nixos-config=/tmp/ibus.nix
```
result:

![i3](https://s13.postimg.org/ljly3p8tz/image.png)
