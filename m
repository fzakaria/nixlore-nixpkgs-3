From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Wed, 11 Aug 2021 11:26:02 +0000
Message-ID: <70177.rc686739174@nixpkgs.nixlore.dev>
In-Reply-To: <70177.patch.778525fd49bc@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.patch.778525fd49bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r686739174
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -30,6 +30,12 @@ stdenv.mkDerivation rec {
>        url = "https://salsa.debian.org/fonts-team/fontforge/raw/76bffe6ccf8ab20a0c81476a80a87ad245e2fd1c/debian/patches/0001-add-extra-cmake-install-rules.patch";
>        sha256 = "u3D9od2xLECNEHhZ+8dkuv9818tPkdP6y/Tvd9CADJg=";
>      })
> +    # Fix segmentation fault with some fonts.
> +    # This is merged and should be present in the next release.
> +    (fetchpatch {

:+1: for the patch.
