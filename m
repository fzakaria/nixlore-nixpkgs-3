From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau blocking nvidia driver
Date: Tue, 05 Jul 2016 12:20:24 +0000
Message-ID: <16711.c230462797@nixpkgs.nixlore.dev>
In-Reply-To: <16711@nixpkgs.nixlore.dev>
References: <16711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16711#issuecomment-230462797
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you allow Unfree? This works with my gfx460:

```
  nixpkgs.config = {
    allowUnfree = true;
  };

  services.xserver = {
    enable = true;
    layout = "us,de";
    xkbOptions = "grp:switch,grp:alt_shift_toggle";

    videoDrivers = [ "nvidia" ];

    desktopManager.xfce.enable = true;
    desktopManager.default = "none";
    desktopManager.xterm.enable = false;
    displayManager = {
      lightdm.enable = true;
      };
    windowManager.default = "i3";
    windowManager.i3.enable = true;
  };
```
