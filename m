From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Thu, 05 Mar 2020 22:10:21 +0000
Message-ID: <79793.rc388596851@nixpkgs.nixlore.dev>
In-Reply-To: <79793.patch.5026ae226380@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev> <79793.patch.5026ae226380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#discussion_r388596851
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -35,12 +35,7 @@ for i in $out/lib/librt-*.so $out/lib/libpcre*; do
>      $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
>  done
>  
> -# Fix the libc linker script.
>  export PATH=$out/bin
> -cat $out/lib/libc.so | sed "s|/nix/store/e*-[^/]*/|$out/|g" > $out/lib/libc.so.tmp

I's not entirely clear to me if this could cause problems. I would expect this to be unnecessary with [`allowedReferences = [];`](https://github.com/NixOS/nixpkgs/blob/23aa5ff8783958bb39a02428fa566a944f8aad2e/pkgs/stdenv/linux/make-bootstrap-tools.nix#L191-L194), but it seems like that already existed these where introduced.
