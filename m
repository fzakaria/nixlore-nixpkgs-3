From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Don't change the rpath to point to gcc4.9
Date: Mon, 29 May 2017 19:39:08 +0000
Message-ID: <26213.rc118979406@nixpkgs.nixlore.dev>
In-Reply-To: <26213.patch.1fdf42d4612b@nixpkgs.nixlore.dev>
References: <26213@nixpkgs.nixlore.dev> <26213.patch.1fdf42d4612b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26213#discussion_r118979406
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -106,7 +106,7 @@ buildPythonPackage rec {
>    postFixup = let
>      rpath = stdenv.lib.makeLibraryPath
>        (if cudaSupport then
> -        [ gcc49.cc.lib zlib cudatoolkit cudnn
> +        [ gcc.cc.lib zlib cudatoolkit cudnn
>            linuxPackages.nvidia_x11 ]
>        else
>          [ gcc.cc.lib zlib ]

You can change it here as well.
