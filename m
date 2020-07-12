From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud
Date: Sun, 12 Jul 2020 22:18:09 +0000
Message-ID: <84686.c657283566@nixpkgs.nixlore.dev>
In-Reply-To: <84686@nixpkgs.nixlore.dev>
References: <84686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84686#issuecomment-657283566
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark okay I did something similar, though not with a wrapper which is probably a little hackish I am not sure:
https://github.com/ZerataX/nur-packages/blob/master/pkgs/MangoHud/combined.nix
```nix
{ pkgs, lib }:
let
  mangohud_64 = pkgs.callPackage ./default.nix { };
  mangohud_32 = pkgs.pkgsi686Linux.callPackage ./default.nix { libprefix="lib32"; };
in

pkgs.buildEnv rec {
  name = "mangohud";

  paths = [
    mangohud_64
    mangohud_32
  ];

  meta = with lib; {
    description = "A Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more.";
    homepage = "https://github.com/flightlessmango/MangoHud";
  };
```

but this allows me now to use mangohud with 64 and 32 bit applications
