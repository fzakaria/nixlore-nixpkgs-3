From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 21 Dec 2024 21:30:24 +0000
Message-ID: <9415.c2558245603@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-2558245603
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are like me, and just want to replicate what nixos does to create /run/opengl-driver on non-nixos systems then all you need to do is the following. No need to have special environment variables or namespaces.

For `Intel` or `AMD` graphics cards, do the following. There is no need for special AMD drivers any more
```
sudo nix-build --out-link /run/opengl-driver  '<nixpkgs>' -A mesa.drivers
```
For `Nvidia`, you need to do a little more work, since you need multiple things

First create `opengl-dir.nix`
```nix
{
  lib ? import ( <nixpkgs> + /lib),
  pkgs ? import <nixpkgs> {
    config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "nvidia-x11"
      ];
  },
  buildEnv ? pkgs.buildEnv,
  mesa ? pkgs.mesa,
  linuxPackages ? pkgs.linuxPackages,
  nvidia-vaapi-driver ? pkgs.nvidia-vaapi-driver
}:

buildEnv {
  name = "opengl-dir";
  paths = [
    mesa.drivers
    linuxPackages.nvidia_x11.out
    nvidia-vaapi-driver
  ];
}
```
Then link it into place.
```
sudo nix-build --out-link /run/opengl-driver opengl-dir.nix
```
