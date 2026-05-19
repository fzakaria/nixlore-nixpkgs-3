From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neverball: update to 1.7.0-alpha.3 and add Darwin support
Date: Tue, 19 May 2026 02:23:10 +0000
Message-ID: <521749.rc3263291890@nixpkgs.nixlore.dev>
In-Reply-To: <521749.patch.215088e017ea@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev> <521749.patch.215088e017ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749#discussion_r3263291890
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519022310.bE4ut5eSDSip3yO95MxPr8rJ3L9t9MA8dfhE9bA8Uzk@z>

> diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
> @@ -77,40 +79,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            $out/share/icons/hicolor/''${size}x''${size}/apps/neverputt.png
> +      done
> +
> +      install -Dm644 dist/neverball.appdata.xml $out/share/metainfo/neverball.metainfo.xml
> +
> +      install -Dm644 dist/neverball.6 $out/share/man/man6/neverball.6
> +      install -Dm644 dist/neverputt.6 $out/share/man/man6/neverputt.6
> +      install -Dm644 dist/mapc.1 $out/share/man/man1/mapc.1

These probably make sense in the Darwin case too, not just Linux.
