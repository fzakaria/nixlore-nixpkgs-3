From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Sat, 17 Nov 2018 11:09:03 +0000
Message-ID: <49557.rc234404890@nixpkgs.nixlore.dev>
In-Reply-To: <49557.rc229913577@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev> <49557.rc229913577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#discussion_r234404890
X-GitHub-Login: LnL7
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

Great, I tried to split this out into 2 separate derivations at some point but not rebuilding llvm is even better.
