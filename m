From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: fix hash and drop patches
Date: Sun, 02 Feb 2020 16:53:58 +0000
Message-ID: <79025.rc373859843@nixpkgs.nixlore.dev>
In-Reply-To: <79025.patch.02fe8cbd3163@nixpkgs.nixlore.dev>
References: <79025@nixpkgs.nixlore.dev> <79025.patch.02fe8cbd3163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79025#discussion_r373859843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -6,25 +6,11 @@ stdenv.mkDerivation rec {
> [...]
> -    ./patches/0011-Missing-prototypes.patch
> -    ./patches/0012-Fix-getline.patch
> -    ./patches/0013-Fix-man-pages.patch
> -    ./patches/0021-Fix-gcc-warnings.patch
> -    ./patches/0023-Exclusive-options.patch
> -    ./patches/0024-Check-tempdir-creation.patch
> -    ./patches/0025-Languages.patch
> -    ./patches/0030-Display-whole-multibyte-character.patch

Some of these still might make sense when updated from https://salsa.debian.org/debian/ispell/tree/debian/3.4.00-8/debian/patches. Why they did not upstream them even after all these years is beyond me.

Or if this is intended only for the German dictionary we might make it local as [originally suggested](https://github.com/NixOS/nixpkgs/pull/36155#issuecomment-369531974).

Or maybe we are fine with vanilla ispell, even though some of those patches look like they should definitely be upstreamed.
