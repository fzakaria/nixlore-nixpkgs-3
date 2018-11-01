From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Thu, 01 Nov 2018 11:02:56 +0000
Message-ID: <49557.rc230006448@nixpkgs.nixlore.dev>
In-Reply-To: <49557.rc229913577@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev> <49557.rc229913577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#discussion_r230006448
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -29,7 +29,7 @@ in rec {
>        ./patches/disable-test-inherit-env.patch
>      ];
>  
> -    forceBundledLLVM = true;
> +    withBundledLLVM = false;

Compiling rustc with the bundled llvm takes about 1h05 for llvm and 55 min for rustc. So this halves compilation time.
Note that fedora disables codegen tests when using the bundled llvm.
