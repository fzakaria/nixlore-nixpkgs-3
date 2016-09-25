From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: darwin bootstrap fixes
Date: Sun, 25 Sep 2016 10:59:20 +0000
Message-ID: <18930.rc80379309@nixpkgs.nixlore.dev>
In-Reply-To: <18930.patch.3835a1917fe0@nixpkgs.nixlore.dev>
References: <18930@nixpkgs.nixlore.dev> <18930.patch.3835a1917fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18930#discussion_r80379309
X-GitHub-Login: LnL7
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

`out` is the default output
