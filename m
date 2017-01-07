From: "sunnystormy" <sunnystormy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Godot: Packaging a Godot binary and running it only displays a gray window.
Date: Sat, 07 Jan 2017 23:05:37 +0000
Message-ID: <21743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21743
X-GitHub-Login: sunnystormy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running a Godot-based binary that's been packaged, a window will display, but with no content.


### Steps to reproduce
Export a Godot project into a fat binary using the X11 export template (non-fat binaries won't even run). Build a package using the below "default.nix" configuration file. Replace the folder and binary names with your own. (It's interesting, because the build process never complains about anything GL-related...)

`
    {stdenv, libX11, libXinerama, libXcursor, libXrandr, freetype, alsaLib, libpulseaudio}:

        stdenv.mkDerivation {
            name = "shader_mats";
            src = ./shadermats.tar;

            libPath = stdenv.lib.makeLibraryPath [
                libX11
                libXinerama
                libXcursor
                libXrandr
                freetype
                alsaLib
                libpulseaudio
            ];

            phases = [ "unpackPhase" "installPhase" ];
            installPhase = ''
                mkdir -p "$out/shadermats"
                cp -r shader_mats "$out/shadermats"
                chmod +x "$out/shadermats/shader_mats"

                patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath "$libPath" "$out/shadermats/shader_mats"

                mkdir "$out/bin"
                ln -s "$out/shadermats/shader_mats" "$out/bin/shader_mats"
            '';
        }
`

Upon running from the command line, this error also gets displayed at the top:

`ERROR: _load_settings_binary: Corrupted header in binary engine.cfb (not ECFG)
   At: core/globals.cpp:773.
`

Created a ticket in the Godot repo here: https://github.com/godotengine/godot/issues/7472

## Technical details

* System: 16.09.1423.b0539b9 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1423.b0539b9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21743
