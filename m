From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 08:25:39 +0000
Message-ID: <37819.rc177011679@nixpkgs.nixlore.dev>
In-Reply-To: <37819.rc177011299@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev> <37819.rc177011299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#discussion_r177011679
X-GitHub-Login: Mic92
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

Or maybe just fetch it: `https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=resolv/base64.c;hb=2d813d7b77ba8341a0a982d74bb59f5a0d775784`
