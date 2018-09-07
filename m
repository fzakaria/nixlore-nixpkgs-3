From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: remove unsupported versions
Date: Fri, 07 Sep 2018 14:51:32 +0000
Message-ID: <44191.rc215985427@nixpkgs.nixlore.dev>
In-Reply-To: <44191.rc215800236@nixpkgs.nixlore.dev>
References: <44191@nixpkgs.nixlore.dev> <44191.rc215800236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44191#discussion_r215985427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6799,37 +6799,13 @@ with pkgs;
> [...]
> -    libgit2 = libgit2_0_25;
> -    openblas = openblasCompat;
> -    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
> -    llvm = llvm_38;
> -  };
> -
> -  julia_06 = callPackage ../development/compilers/julia/0.6.nix {
> +  julia = callPackage ../development/compilers/julia {

However I should have kept `julia_06` as an alias. Because now `julia = julia_06`.
