From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_10: rc3 -> rc4 -> rc5, polly enabled by default
Date: Tue, 17 Mar 2020 19:30:57 +0000
Message-ID: <82781.rc393919883@nixpkgs.nixlore.dev>
In-Reply-To: <82781.patch.cdee144dfc0d@nixpkgs.nixlore.dev>
References: <82781@nixpkgs.nixlore.dev> <82781.patch.cdee144dfc0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82781#discussion_r393919883
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -30,16 +30,11 @@ let
>    in {
>  
>      llvm = callPackage ./llvm.nix { };

Why not enable polly here? It would merely add a new shared library. Then the clang build would pick up the polly functionality and make it available though a flag to `clang`.
