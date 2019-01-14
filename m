From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_6, llvm_7: build all default targets
Date: Mon, 14 Jan 2019 17:35:44 +0000
Message-ID: <53941.rc247586718@nixpkgs.nixlore.dev>
In-Reply-To: <53941.rc247543864@nixpkgs.nixlore.dev>
References: <53941@nixpkgs.nixlore.dev> <53941.rc247543864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53941#discussion_r247586718
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
> @@ -28,9 +26,6 @@ let
>    shortVersion = with stdenv.lib;
>      concatStringsSep "." (take 1 (splitString "." release_version));
>  
> -  inherit
> -    (import ../common.nix { inherit (stdenv) lib; })
> -    llvmBackendList;

No, indeed. Removed.
