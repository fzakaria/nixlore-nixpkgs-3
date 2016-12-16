From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use minimal python to bootstrap clang
Date: Fri, 16 Dec 2016 11:29:12 +0000
Message-ID: <21078.rc92796334@nixpkgs.nixlore.dev>
In-Reply-To: <21078.rc92006057@nixpkgs.nixlore.dev>
References: <21078@nixpkgs.nixlore.dev> <21078.rc92006057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21078#discussion_r92796334
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5127,9 +5127,34 @@ in
> [...]
> +        self = python27Boot;
> +        inherit (darwin) CF configd;
> +      };
> +
> +      llvmPackages = callPackage ../development/compilers/llvm/3.7 {
> +        cmake = cmakeBoot;
> +        libxml2 = libxml2Boot;
> +        python2 = python27Boot;

Is there a reason not to do this on linux? It's only used when building llvmPackages_*
