From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] league-of-moveable-type: fix raleway integration
Date: Wed, 19 Oct 2016 18:01:00 +0000
Message-ID: <19688.rc84130483@nixpkgs.nixlore.dev>
In-Reply-To: <19688.patch.d1c2341c8942@nixpkgs.nixlore.dev>
References: <19688@nixpkgs.nixlore.dev> <19688.patch.d1c2341c8942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19688#discussion_r84130483
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/league-of-moveable-type/default.nix b/pkgs/data/fonts/league-of-moveable-type/default.nix
> @@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/share/fonts/truetype
>      cp */*.otf $out/share/fonts/truetype
> +    # for Raleway, where the fonts are already in /share/…
> +    cp */share/fonts/truetype/*.otf $out/share/fonts/truetype

Hmm, it is a bit odd that the OTF files are placed in `$out/share/fonts/truetype` in this package. Conventionally they should be in `$out/share/fonts/opentype`.
