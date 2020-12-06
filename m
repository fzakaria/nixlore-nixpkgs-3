From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: add mono build
Date: Sun, 06 Dec 2020 19:17:21 +0000
Message-ID: <42160.c739549312@nixpkgs.nixlore.dev>
In-Reply-To: <42160@nixpkgs.nixlore.dev>
References: <42160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42160#issuecomment-739549312
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested and in the meantime, I am able to run [the official Godot Mono version](https://downloads.tuxfamily.org/godotengine/3.2.3/mono/Godot_v3.2.3-stable_mono_x11_64.zip) on NixOS in a chroot env using the following `shell.nix`:
``` nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "godot-mono-env";
  targetPkgs = pkgs: (with pkgs;
    [
      libpulseaudio
      xorg.libX11
      xorg.libXcursor
      xorg.libXinerama
      xorg.libXrandr
      xorg.libXrender
      xorg.libXi
      alsaLib
      libGL
      msbuild
    ]);
}).env
```
