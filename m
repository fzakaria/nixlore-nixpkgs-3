From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cython: 0.27.3 -> 0.28.1
Date: Thu, 26 Apr 2018 22:06:40 +0000
Message-ID: <37396.rc184544819@nixpkgs.nixlore.dev>
In-Reply-To: <37396.patch.59cf9b51c0d0@nixpkgs.nixlore.dev>
References: <37396@nixpkgs.nixlore.dev> <37396.patch.59cf9b51c0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37396#discussion_r184544819
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
> @@ -46,10 +37,6 @@ buildPythonPackage rec {
>        ${if stdenv.cc.isClang or false then ''--exclude="(cpdef_extern_func|libcpp_algo)"'' else ""}
>    '';
>  
> -  # Disable tests temporarily
> -  # https://github.com/cython/cython/issues/1676
> -  doCheck = false;

This broke Cython on darwin. #39576 fixes it for me
