From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neverball: update to 1.7.0-alpha.3 and add Darwin support
Date: Tue, 19 May 2026 03:08:53 +0000
Message-ID: <521749.rc3263421807@nixpkgs.nixlore.dev>
In-Reply-To: <521749.rc3263287976@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev> <521749.rc3263287976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749#discussion_r3263421807
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519030853.2JyMF7cPpDWTwj2qqwd7Tw3EdMfyRLqnP5BFT9zwDR0@z>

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

No no I am a fan of that, it's the pattern I've copied for a lot of packages, as many rely on the .app structure for loading, so a symlink is often required. will fix
