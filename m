From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.0.a51 -> 2.1.0
Date: Fri, 16 Jun 2017 12:18:03 +0000
Message-ID: <26633.rc122428318@nixpkgs.nixlore.dev>
In-Reply-To: <26633.patch.74db22ab8296@nixpkgs.nixlore.dev>
References: <26633@nixpkgs.nixlore.dev> <26633.patch.74db22ab8296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26633#discussion_r122428318
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -67,7 +69,7 @@ let
>        #
>        # For now, fix this by 1) pinning the llvm version; 2) manually setting LLVM_VERSION
>        # to something the makefile will recognize.
> -      sed '52iLLVM_VERSION=3.8.0' -i compiler/Makefile.unix
> +      sed '52iLLVM_VERSION=3.8.1' -i compiler/Makefile.unix

`LLVM_VERSION=${lib.getVersion llvm}`
