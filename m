From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 07:56:43 +0000
Message-ID: <45340.rc211170333@nixpkgs.nixlore.dev>
In-Reply-To: <45340.patch.b693fed439df@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.patch.b693fed439df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r211170333
X-GitHub-Login: Ericson2314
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

Don't forget to update pkgs/development/compilers/gcc/snapshot/default.nix too
