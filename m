From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 15:49:54 +0000
Message-ID: <37819.rc177141287@nixpkgs.nixlore.dev>
In-Reply-To: <37819.rc177011299@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev> <37819.rc177011299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#discussion_r177141287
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

> You should also point out that this code is coming from glibc. This safes people from reviewing the code below.

I don't believe this code originated with glibc.  Also, note the OpenBSD comment header.  This used to be in the OpenBSD tree, not sure of history before that.  Good call re:fetching though-- the current version in glibc is still liberally licensed so might be the way to go.
