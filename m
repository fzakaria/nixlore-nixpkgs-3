From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin-stdenv: remove python dependencies
Date: Sat, 03 Jun 2017 10:57:40 +0000
Message-ID: <26310.rc119984538@nixpkgs.nixlore.dev>
In-Reply-To: <26310.patch.9e2aba35728d@nixpkgs.nixlore.dev>
References: <26310@nixpkgs.nixlore.dev> <26310.patch.9e2aba35728d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26310#discussion_r119984538
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/llvm.nix b/pkgs/development/compilers/llvm/4/llvm.nix
> @@ -38,9 +39,13 @@ in stdenv.mkDerivation rec {
>      mv compiler-rt-* $sourceRoot/projects/compiler-rt
>    '';
>  
> -  outputs = [ "out" "man" ] ++ stdenv.lib.optional enableSharedLibraries "lib";
> +  outputs = [ "out" ]
> +    ++ stdenv.lib.optional enableSharedLibraries "lib"
> +    ++ stdenv.lib.optional enableManpages "man";

order has changed
