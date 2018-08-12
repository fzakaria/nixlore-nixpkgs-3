From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: fix build on Darwin
Date: Sun, 12 Aug 2018 10:24:57 +0000
Message-ID: <44912.rc209450274@nixpkgs.nixlore.dev>
In-Reply-To: <44912.patch.85c43675d090@nixpkgs.nixlore.dev>
References: <44912@nixpkgs.nixlore.dev> <44912.patch.85c43675d090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44912#discussion_r209450274
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/dcraw/default.nix b/pkgs/tools/graphics/dcraw/default.nix
> @@ -8,15 +8,18 @@ stdenv.mkDerivation rec {
>      sha256 = "1fdl3xa1fbm71xzc3760rsjkvf0x5jdjrvdzyg2l9ka24vdc7418";
>    };
>  
> -  buildInputs = [ libjpeg lcms2 gettext jasper ];
> +  buildInputs = [ libjpeg lcms2 gettext jasper ]
> +    ++ stdenv.lib.optional stdenv.isDarwin libiconv;

I think this doesn't need to be conditional anymore.
