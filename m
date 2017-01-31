From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make services.xserver.xkbDir conflict free when overriden.
Date: Tue, 31 Jan 2017 08:06:48 +0000
Message-ID: <21888.c276299371@nixpkgs.nixlore.dev>
In-Reply-To: <21888@nixpkgs.nixlore.dev>
References: <21888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21888#issuecomment-276299371
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please revert, as it breaks my config (mentioned in https://github.com/NixOS/nixpkgs/issues/22290)
both the keyboard and the mouse are connected over the usb-hub of my screen, which is a dell u2715h to my pc, which is a lenovo thinkcentre

relevant part of my (broken) config:
```
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.libinput.enable = true;
  services.xserver.videoDrivers = [ "intel" ];
  services.xserver.desktopManager.xterm.enable = false;
  services.xserver.windowManager.default = "xmonad";
  services.xserver.windowManager.xmonad.enable = true;
  services.xserver.windowManager.xmonad.enableContribAndExtras = true;
  services.xserver.xkbOptions = "eurosign:e";

  boot.kernelPackages = pkgs.linuxPackages_latest;
```
