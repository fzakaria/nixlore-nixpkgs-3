From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud
Date: Mon, 17 Aug 2020 01:41:12 +0000
Message-ID: <84686.c674613710@nixpkgs.nixlore.dev>
In-Reply-To: <84686@nixpkgs.nixlore.dev>
References: <84686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84686#issuecomment-674613710
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Version 0.5.1](https://github.com/flightlessmango/MangoHud/releases/tag/v0.5.1) was just released but that changed quite a few things around. 
instead of using two different binaries it now uses [`$lib`](https://man7.org/linux/man-pages/man8/ld.so.8.html) to decide where the 32/64bit libaries are, but it seems to me that this always expands to 'lib' on NixOS
https://github.com/flightlessmango/MangoHud/blob/e56b7ded15b7cdaafc0bdb3c41961057eff44b97/src/meson.build#L9

This is what I have so far.
Having to ignore collisions is also not really that cool.
```nix
{ stdenv, pkgs, lib
, libXNVCtrl
}:
let
  mangohud_64 = pkgs.callPackage ./default.nix { libXNVCtrl = libXNVCtrl; };
  mangohud_32 = pkgs.pkgsi686Linux.callPackage ./default.nix { libXNVCtrl = libXNVCtrl; };
in
pkgs.buildEnv rec {
  name = "mangohud-${mangohud_64.version}";

  paths = [
    mangohud_32
  ] ++
  lib.lists.optionals
    stdenv.is64bit
    [ mangohud_64 ]
  ;

  postBuild = ''
    pushd "$out/share/vulkan/implicit_layer.d/"
    substitute ./MangoHud.json ./MangoHud.json.new \
      --replace "${mangohud_32}" "$out"
    mv MangoHud.json.new MangoHud.json
    popd
  '';

  ignoreCollisions = true;

  meta = mangohud_64.meta;
}
```

Well having a running 0.4.1 version would be nice enough, just thought I write about this somewhere
