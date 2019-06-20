From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: try fixing darwin build by upstream patch
Date: Thu, 20 Jun 2019 12:17:09 +0000
Message-ID: <63555.rc295777681@nixpkgs.nixlore.dev>
In-Reply-To: <63555.rc295775922@nixpkgs.nixlore.dev>
References: <63555@nixpkgs.nixlore.dev> <63555.rc295775922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63555#discussion_r295777681
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnumeric/default.nix b/pkgs/applications/office/gnumeric/default.nix
> @@ -14,9 +14,19 @@ in stdenv.mkDerivation rec {
>      sha256 = "0c8dl1kvnj3g32qy3s92qpqpqfy0in59cx005gjvvzsflahav61h";
>    };
>  
> +  patches = stdenv.lib.optional stdenv.isDarwin
> +    # https://gitlab.gnome.org/GNOME/gnumeric/issues/402
> +    (fetchurl {
> +      name = "math-gamma.patch";
> +      url = "https://gitlab.gnome.org/GNOME/gnumeric/uploads"

OK.  I've always been borderline on this.  This particular case isn't too long, but generally I'm trying to keep lines short (80&ndash;100), as otherwise they tend not to play too nice e.g. with 3-way merge tools.
