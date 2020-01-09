From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geary crashes on startup
Date: Thu, 09 Jan 2020 22:25:04 +0000
Message-ID: <77397.c572785175@nixpkgs.nixlore.dev>
In-Reply-To: <77397@nixpkgs.nixlore.dev>
References: <77397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77397#issuecomment-572785175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Test setup 1:**

foo.nix:
```
{ pkgs, ... }:

{
  users.users.pbb = {
    initialPassword = "foobar";
    isNormalUser = true;
    packages = with pkgs; [
      gnome3.geary
    ];
  };
  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.wayland = false;
  services.xserver.desktopManager.gnome3.enable = true;
}
```

$ nixos-rebuild build-vm -I nixos-config=foo.nix
$ ./result/bin/run-nixos-vm -vga qxl

Result: geary starts up fine


**Test setup 2:**

foo.nix:
```
{ pkgs, ... }:

{
  users.users.pbb = {
    initialPassword = "foobar";
    isNormalUser = true;
    packages = with pkgs; [
      gnome3.geary
    ];
  };
  programs.sway.enable = true;
}
```

$ nixos-rebuild build-vm -I nixos-config=foo.nix
$ ./result/bin/run-nixos-vm -vga qxl

Result:

![screenshot](https://user-images.githubusercontent.com/3250809/72109911-3d20d080-3337-11ea-9c8f-2a20b0ed6226.png)
