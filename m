From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add gccStdenv for darwin
Date: Mon, 18 Sep 2017 03:37:47 +0000
Message-ID: <28889.rc139333264@nixpkgs.nixlore.dev>
In-Reply-To: <28889.rc136845974@nixpkgs.nixlore.dev>
References: <28889@nixpkgs.nixlore.dev> <28889.rc136845974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28889#discussion_r139333264
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5322,6 +5322,13 @@ with pkgs;
>    gcc = gcc6;
>    gcc-unwrapped = gcc.cc;
>  
> +  gccStdenv = if (!stdenv.isDarwin) then stdenv else stdenv.override {
> +    allowedRequisites = null;
> +    cc = gcc;
> +    # Include unwrapped binaries like AS, etc. and remove libcxx/libcxxabi

One can add a `-Q` flag so it uses binutils as instead. I guess cctools' `as` is just a shim that uses either binutils' `as` or llvm's assembler via clang.
