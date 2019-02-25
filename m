From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Mon, 25 Feb 2019 17:44:07 +0000
Message-ID: <56281.rc259940409@nixpkgs.nixlore.dev>
In-Reply-To: <56281.patch.d932883093bb@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.patch.d932883093bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259940409
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -24,14 +24,17 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  patches =
> +  patches = [ (fetchpatch {
> +    name = "boehm-gc-7.6.0-sys_select.patch";
> +    url = "https://gitweb.gentoo.org/proj/musl.git/plain/dev-libs/boehm-gc/files/boehm-gc-7.6.0-sys_select.patch?id=85b6a600996bdd71162b357e9ba93d8559342432";
> +    sha256 = "1gydwlklvci30f5dpp5ccw2p2qpph5y41r55wx9idamjlq66fbb3";
> +  }) ] ++

Is this still needed? It was explicitly removed in a recent-ish PR with the idea that this didn't hurt but didn't help, IIRC.  Might be good to check.
