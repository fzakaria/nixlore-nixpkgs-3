From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix all plugins build
Date: Mon, 01 May 2017 16:29:48 +0000
Message-ID: <25393.rc114150267@nixpkgs.nixlore.dev>
In-Reply-To: <25393.patch.db8243566004@nixpkgs.nixlore.dev>
References: <25393@nixpkgs.nixlore.dev> <25393.patch.db8243566004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25393#discussion_r114150267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -125,10 +127,11 @@ rec {
> [...]
> -    buildInputs = [ gimp pkgs.fftw pkgs.autoreconfHook pkgs.pkgconfig pkgs.gtk2
> -      pkgs.intltool
> -    ]
> -      ++ gimp.nativeBuildInputs;
> +    buildInputs = with pkgs; [ 
> +      fftw 
> +      autoreconfHook
> +      intltool

autoreconfHook and intltool belong to `nativeBuildInputs`
