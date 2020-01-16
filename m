From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Thu, 16 Jan 2020 13:10:59 +0000
Message-ID: <77642.rc367408002@nixpkgs.nixlore.dev>
In-Reply-To: <77642.rc367258785@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.rc367258785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r367408002
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -9,14 +9,26 @@ stdenv.mkDerivation rec {
> [...]
>      ++ stdenv.lib.optional withRootSupport root;
>    propagatedBuildInputs = [ zlib ];
>  
>    enableParallelBuilding = true;
>  
> +  postPatch = ''
> +    touch pyext/yoda/*.{pyx,pxd}
> +  '';

This is needed to regenerate the cython C++ code  (remember, this is built with "make"), the one in the release tarball doesn't support python3.7.
