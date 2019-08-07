From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 20:53:41 +0000
Message-ID: <53734.rc311758332@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc311755104@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc311755104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311758332
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> -    urls = [ "http://ftp.de.debian.org/debian/pool/main/n/noweb/noweb_2.11b.orig.tar.gz"
> -             "ftp://www.eecs.harvard.edu/pub/nr/noweb.tgz"
> -          ];
> -    sha256 = "10hdd6mrk26kyh4bnng4ah5h1pnanhsrhqa7qwqy6dyv3rng44y9";
> +{ stdenv, fetchFromGitHub, gawk, groff, icon-lang ? null }:
> +
> +let noweb = stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

Good catch, thanks. I originally wrote this a before that was the case.
