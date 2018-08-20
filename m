From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 15:46:16 +0000
Message-ID: <45340.rc211311307@nixpkgs.nixlore.dev>
In-Reply-To: <45340.rc211170333@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.rc211170333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r211311307
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -316,6 +317,10 @@ stdenv.mkDerivation ({
>        "--with-gnu-as" "--without-gnu-ld"
>      ]
>      ++ optional (targetPlatform == hostPlatform && targetPlatform.libc == "musl") "--disable-libsanitizer"
> +    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc") [
> +      "--with-long-double-128"
> +      "--enable-softfloat"
> +    ]

Will do. BTW, is 'snapshot' supposed to hold any particular version? Or is it just updated whenever someone feels like it?
