From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neverball: update to 1.7.0-alpha.3 and add Darwin support
Date: Tue, 19 May 2026 02:21:57 +0000
Message-ID: <521749.rc3263287976@nixpkgs.nixlore.dev>
In-Reply-To: <521749.patch.4c3c9e9ca61f@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev> <521749.patch.4c3c9e9ca61f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749#discussion_r3263287976
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519022157.MjXMhMogzfxEVj7geJ2fgQGBcD6h5RU99v7-BNirk88@z>

> diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
> @@ -77,40 +79,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        makeWrapper $out/Applications/Never$game.app/Contents/MacOS/Never$game $out/bin/never$game
> +        cp macosx/xcode/''${game}_items/Info.plist $out/Applications/Never$game.app/Contents/Info.plist
> +        cp -r macosx/icons/never$game.icns macosx/xcode/''${game}_items/English.lproj $out/Applications/Never$game.app/Contents/Resources/
> +      done
> +    ''}
> +
> +    cp neverball $out/bin
> +    cp neverputt $out/bin

These overwrite the wrappers created on line 91 in the Darwin case. I had done it that way (real executables in the bundle, wrappers in `bin`) to try and make sure the games showed up with the correct icons in the Dock even when started from the command line, but I don't know whether that was worth it or not. Either way, either this or the wrapper line needs to come out for Darwin.
