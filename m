From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nm-applet/network manager no longer show correct icon or list of wifi connections
Date: Wed, 25 Jan 2017 20:09:13 +0000
Message-ID: <22144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22144
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It used to be that nm-applet would work entirely as expected; show the WiFi icon when connected, and show a list of WiFi options when clicked.

Now the nm-applet icon shows an "unconnected" icon even though I am connected to a working WiFi connection, and there is no list of WiFi options to connect to. When I travel to a location for which my computer does not have the WiFi information saved, I am unable to connect.

![screenshot_2017-01-25_15-03-12](https://cloud.githubusercontent.com/assets/106511/22307170/09a5cd2a-e310-11e6-95f0-674a1d2c67c0.png)

In the above image, my internet connection is working fine and information displayed is incorrect. There should also be about 20 WiFi options listed (including the currently connected one), but none are.

## Technical details

* System: 17.03pre98682.f673243 (Gorilla)
* Nix version: nix-env (Nix) 1.11.5

Here is my network-related nix config:

```
  networking = {
    hostName = "xps";
    networkmanager.enable = true;
    enableB43Firmware = true;
  };

  environment.systemPackages = with pkgs; [
    networkmanagerapplet
  ];

  users.extraUsers.andy = {
    isNormalUser = true;
    description = "Andrew Kelley";
    extraGroups = [ "wheel"  "networkmanager" "video" "power" "vboxusers" "audio" ];
    uid = 1000;
  };
  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
  };

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22144
