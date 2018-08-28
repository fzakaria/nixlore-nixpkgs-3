From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 12:31:51 +0000
Message-ID: <45703.rc213293486@nixpkgs.nixlore.dev>
In-Reply-To: <45703.rc213292859@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev> <45703.rc213292859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#discussion_r213293486
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig texinfo ];
>    buildInputs = [ libuuid gettext ];
>  
> +  preConfigure = stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
> +    NIX_CFLAGS_COMPILE+=" -D__GNUC_PREREQ(maj,min)=0"

This can be also done in nix, no?
```nix
NIX_CFLAGS_COMPILE = stdenv.lib.optional stdenv.hostPlatform.isMusl " -D__GNUC_PREREQ(maj,min)=0";
```
