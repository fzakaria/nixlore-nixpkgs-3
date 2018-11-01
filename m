From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Thu, 01 Nov 2018 01:04:26 +0000
Message-ID: <49557.rc229913577@nixpkgs.nixlore.dev>
In-Reply-To: <49557.patch.4b0d441cc4db@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev> <49557.patch.4b0d441cc4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#discussion_r229913577
X-GitHub-Login: Mic92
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

@LnL7 @dtzWill anyone who does remember why we switched away from this option? I thing this option was true at some point.
