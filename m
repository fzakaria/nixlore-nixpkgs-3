From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Mon, 25 Feb 2019 09:02:01 +0000
Message-ID: <56312.rc259728164@nixpkgs.nixlore.dev>
In-Reply-To: <56312.patch.83ec5c102b02@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.patch.83ec5c102b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259728164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -22,11 +22,16 @@ buildPythonPackage rec {
>      export LANG="en_US.UTF-8";
>    '';
>  
> -  patchPhase = let
> +  postPatch =  let
>      libc = if stdenv.isDarwin then "libc.dylib" else "libc.so.6";

This could actually just be `"libc${stdenv.hostPlatform.extensions.sharedLibrary}"`.
