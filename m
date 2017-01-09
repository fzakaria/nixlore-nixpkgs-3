From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 0.91 -> 0.92
Date: Mon, 09 Jan 2017 09:19:52 +0000
Message-ID: <21765.rc95120257@nixpkgs.nixlore.dev>
In-Reply-To: <21765.patch.67573c942e7b@nixpkgs.nixlore.dev>
References: <21765@nixpkgs.nixlore.dev> <21765.patch.67573c942e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21765#discussion_r95120257
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -51,24 +30,18 @@ stdenv.mkDerivation rec {
> [...]
> -      unzip ${boxmaker};
> -      cp boxmake-upd-0.85/* $out/share/inkscape/extensions/
> -      rm -Rf boxmake-upd-0.85
> -      "
> -    else 
> -      ""
> -    }
> +  configurePhase = ''

Have you tried not specifying `configurePhase`? It looks like what would happen by default when you just add `cmake` to `buildInputs` (because of a `setup-hook` in `cmake`)
