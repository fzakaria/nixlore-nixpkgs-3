From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross compiling for v4, v5, v6.
Date: Tue, 22 May 2018 18:23:17 +0000
Message-ID: <40604.rc190004988@nixpkgs.nixlore.dev>
In-Reply-To: <40604.rc188815604@nixpkgs.nixlore.dev>
References: <40604@nixpkgs.nixlore.dev> <40604.rc188815604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40604#discussion_r190004988
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
> @@ -148,7 +155,9 @@ in stdenv.mkDerivation (rec {
>      ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${release_version}.dylib
>    '';
>  
> -  doCheck = stdenv.isLinux && (!stdenv.isi686);
> +  doCheck = stdenv.isLinux
> +         && (!stdenv.isi686)
> +         && (stdenv.buildPlatform == stdenv.hostPlatform);

Huh, you're right, thanks!
