From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 17:43:30 +0000
Message-ID: <37819.rc177176761@nixpkgs.nixlore.dev>
In-Reply-To: <37819.rc177011299@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev> <37819.rc177011299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#discussion_r177176761
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netcat-openbsd/default.nix b/pkgs/tools/networking/netcat-openbsd/default.nix
> @@ -25,8 +25,9 @@ stdenv.mkDerivation rec {
>      for i in $(cat ../debian/patches/series); do
>        patch -p1 < "../debian/patches/$i"
>      done
> +  '' + stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
> +    patch -p1 -i ${./musl.patch}

Fetching it is a good idea--looks like the gentoo-musl project's patch is fetch-friendly (the alpine one was close but conflicted re:Makefile which is why I had a local copy).

I'll add BIND link too.
