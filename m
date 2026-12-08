From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 09:19:20 +0000
Message-ID: <555390.rc4838471767@nixpkgs.nixlore.dev>
In-Reply-To: <555390.rc4836376998@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.rc4836376998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4838471767
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208091920.vqS3qeDxuvXTiVdcRuGR7BtnDhK-GRj7kAb3jzluh1A@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +  inherit (sources)
> +    bootstrapAssets
> +    nodeModulesHashes
> +    revision
> +    version
> +    ;
> +
> +  inherit (stdenv) buildPlatform hostPlatform;

Applied `inherit (llvmPackages_23) stdenv;` in 45bf67751, dropped the `stdenv` input, and dropped `llvmPackages.clang` from `nativeBuildInputs` because `stdenv.cc` already provides it. I left out `clang` because `llvmPackages_23.clang` is unused here. I also pointed the Linux `-rpath` entry at `buildPackages.gcc.cc` because `llvmPackages_23.stdenv.cc.cc` resolves to `clang` instead of GCC's runtime libraries.
