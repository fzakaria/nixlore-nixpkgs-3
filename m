From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OCaml Package Updates
Date: Tue, 28 Mar 2017 20:28:18 +0000
Message-ID: <24393.rc108528538@nixpkgs.nixlore.dev>
In-Reply-To: <24393.rc108512245@nixpkgs.nixlore.dev>
References: <24393@nixpkgs.nixlore.dev> <24393.rc108512245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24393#discussion_r108528538
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "2.1.0";
> +  src = fetchurl {
> +    url = http://github.com/xguerin/bitstring/archive/v2.1.0.tar.gz;
> +    sha256 = "0miw4banfpmx4kxrckpqr57b1fcmsqdmspyjx6gqjd4kghm4l7xj";
>    };
>  
> -  patches = [ ./camlp4-git.patch ./meta.patch ./srcdir.patch ];
> +  patches = [ ./camlp4-git.patch ];

On darwin, I get the following trace:

```
building
make flags: SHELL=/nix/store/rafidkx85sv66c1q9iplq6zkjhs2136a-bash-4.4-p12/bin/bash
{ echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
  cat /byteswap.in.h; \
} > byteswap.h-t
cat: /byteswap.in.h: No such file or directory
make: *** [Makefile:127: byteswap.h] Error 1
builder for ‘/nix/store/mgjnwki5lpknbi3c3fczm0fr5nmlj79j-ocaml-bitstring-2.1.0.drv’ failed with exit code 2
```

Wild guess: the issue does not show up on Linux since the `byteswap.h` file is found in the libc.

You may remove the patch, if you prefer something like: `makeFlags = "srcdir=.";`.
