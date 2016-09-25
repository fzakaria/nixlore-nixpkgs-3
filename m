From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: darwin bootstrap fixes
Date: Sun, 25 Sep 2016 11:28:14 +0000
Message-ID: <18930.rc80379767@nixpkgs.nixlore.dev>
In-Reply-To: <18930.patch.3835a1917fe0@nixpkgs.nixlore.dev>
References: <18930@nixpkgs.nixlore.dev> <18930.patch.3835a1917fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18930#discussion_r80379767
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = name;
>  
> -  buildInputs = [ gmp ] ++ stdenv.lib.optional stdenv.isLinux patchelf;
> +  buildInputs = [ gmp.out gmp.dev ] ++ stdenv.lib.optional stdenv.isLinux patchelf;

Is this actually necessary? It used to be that `dev` was included automatically when a package was used as a build input.
