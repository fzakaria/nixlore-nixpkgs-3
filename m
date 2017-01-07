From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Sat, 07 Jan 2017 21:35:29 +0000
Message-ID: <21742.rc95066239@nixpkgs.nixlore.dev>
In-Reply-To: <21742.rc95066230@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev> <21742.rc95066230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#discussion_r95066239
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -52,6 +42,9 @@ stdenv.mkDerivation {
>    # versions.
>    RUSTC_BOOTSTRAP = "1";
>  
> +  # Increase codegen units to introduce parallelism within the compiler.
> +  RUSTFLAGS = "-Ccodegen-units=10";

We should set this only if `enableParallelBuilding` is set to true.
