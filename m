From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 15:53:25 +0000
Message-ID: <37819.rc177142817@nixpkgs.nixlore.dev>
In-Reply-To: <37819.rc177011299@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev> <37819.rc177011299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#discussion_r177142817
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

Appears they're from BIND? https://sourceware.org/git/?p=glibc.git;a=blob;f=resolv/README;h=514e9bb617e710f16126c1474561965a2b35653d;hb=HEAD#l104
