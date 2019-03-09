From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icon cache module breaks non-theme icons
Date: Sat, 09 Mar 2019 18:30:50 +0000
Message-ID: <57134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With `gtk.iconCache.enable = true;` I see

![](https://user-images.githubusercontent.com/705123/54075406-42d50200-429f-11e9-91c2-7f5975eb7700.png)

with `gtk.iconCache.enable = false;`:

![](https://user-images.githubusercontent.com/705123/54075463-dad2eb80-429f-11e9-9eb3-c0205b6ce33c.png)

It is probably due to the fact that the icon in `/share/icons/` instead of `/share/icons/hicolor/256x256/apps/`, and indeed, [moving it there](https://github.com/NixOS/nixpkgs/pull/57130) fixes it. We need a more systemic solution, though.

### Steps to reproduce
```nix
{ pkgs, config, ... }: {
  environment.systemPackages = with pkgs; [
    sublime3-dev
  ];

  services.xserver = {
    enable = true;

    displayManager.gdm = {
      enable = true;
      autoLogin = {
        enable = true;
        user = "me";
      };
    };

    desktopManager.gnome3.enable = true;
  };

  gtk.iconCache.enable = true; # change this to false to fix the icon

  users.extraUsers.me = {
    isNormalUser = true;
    uid = 1000;
    password = "";
  };

  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8048;
}
```

## Technical details

Nixpkgs 34aa254f with the above configuration built using `nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=../nix-playground/gdm-fail.nix`


----

cc @hedning @romildo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57134
