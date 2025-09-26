From: "Panky55" <Panky55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haxe + OpenFl Could not initialize SDL: No available video device.
Date: Fri, 26 Sep 2025 08:29:56 +0000
Message-ID: <40964.c3337358357@nixpkgs.nixlore.dev>
In-Reply-To: <40964@nixpkgs.nixlore.dev>
References: <40964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40964#issuecomment-3337358357
X-GitHub-Login: Panky55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi [@emanueljg](https://github.com/emanueljg)
>
> I was able to compile and run the PiratePig sample in NixOS, using the CPP target. You can create a shell.nix file, enter the shell using the **nix-shell** command and then, run the **haxelib run openfl test cpp** command inside of it.
>
> shell.nix
>
> ```
> { pkgs ? import <nixpkgs> {} }:
> 
> let
>   deps = with pkgs; [
>     libglvnd
>     xorg.libX11
>     xorg.libXext
>     xorg.libXinerama
>     xorg.libXi
>     xorg.libXrandr
>     pulseaudio
>     alsa-lib
>   ];
> in
> 
> pkgs.mkShell {
>   buildInputs = deps;
>   nativeBuildInputs = [ pkgs.makeWrapper ];
> 
>   shellHook = ''
>     export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath deps}:$LD_LIBRARY_PATH
>   '';
> }
> ```
>
> Or you can create a default.nix file and use it to properly package your application in NixOS. First, create the default.nix file, then run **haxelib run openfl test cpp** (will fail when trying to run the application due to missing libraries), then running **nix-build** and finally running **./result/bin/PiratePig**
>
> ```
> { pkgs ? import <nixpkgs> {} }:
> 
> let
>   deps = with pkgs; [
>     libglvnd
>     xorg.libX11
>     xorg.libXext
>     xorg.libXinerama
>     xorg.libXi
>     xorg.libXrandr
>     pkgs.pulseaudio
>     pkgs.alsa-lib
>   ];
> in
> 
> pkgs.stdenv.mkDerivation {
>   pname = "PiratePig";
>   version = "1.0";
> 
>   src = ./.;
> 
>   nativeBuildInputs = [
>     pkgs.pkg-config
>     pkgs.makeWrapper
>   ];
> 
>   buildInputs = deps;
> 
>   installPhase = ''
>     mkdir -p $out/bin
>     cp -r ./Export/linux/bin/* $out/bin
> 
>     # Wrap with proper runtime library path
>     wrapProgram $out/bin/PiratePig \
>       --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath deps}"
>   '';
> }
> ```
>
> PS: Graphics and sound are working!

what are the wayland equivalent's for these packages
