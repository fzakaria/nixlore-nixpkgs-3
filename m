From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: remove unsupported versions
Date: Thu, 06 Sep 2018 22:42:28 +0000
Message-ID: <44191.rc215800236@nixpkgs.nixlore.dev>
In-Reply-To: <44191.patch.8c705beab7c0@nixpkgs.nixlore.dev>
References: <44191@nixpkgs.nixlore.dev> <44191.patch.8c705beab7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44191#discussion_r215800236
X-GitHub-Login: garrison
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

Is there a reason the name `julia_06` was removed?  I have witnessed this oscillate over time and it is frustrating that these names come and go, especially since each minor version of julia before 1.0 is not backwards compatible with others.  At the moment, as of c745ed1f7c5398848c0361e75be3c2d82aaab95b, there is `julia` (which is really julia 0.6), `julia_07`, and `julia_10`, but no way of specifying julia 0.6 explicitly.
