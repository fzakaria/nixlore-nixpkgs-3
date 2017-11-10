From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Fri, 10 Nov 2017 22:27:50 +0000
Message-ID: <30484.rc150351823@nixpkgs.nixlore.dev>
In-Reply-To: <30484.patch.ff023c9bc62e@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.patch.ff023c9bc62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r150351823
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -179,7 +179,7 @@ rec {
>          for i in as ld ar ranlib nm strip readelf objdump; do
>            cp ${binutils.out}/bin/$i $out/bin
>          done
> -        cp -d ${binutils.lib}/lib/lib*.so* $out/lib
> +        cp -d ${binutils.out}/lib/lib*.so* $out/lib

What libraries are left in `${binutils.out}/lib/`?
