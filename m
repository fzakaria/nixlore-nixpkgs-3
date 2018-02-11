From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Sun, 11 Feb 2018 14:43:05 +0000
Message-ID: <34420.rc167437031@nixpkgs.nixlore.dev>
In-Reply-To: <34420.rc167273476@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev> <34420.rc167273476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#discussion_r167437031
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -1,187 +1,112 @@
> [...]
> -
> -    bazel-bin/tensorflow/tools/pip_package/build_pip_package $PWD/dist
> -  '';
> -
> -  # tensorflow depends on tensorflow_tensorboard, which cannot be
> +  # cudatoolkit is split (see https://github.com/NixOS/nixpkgs/commit/bb1c9b027d343f2ce263496582d6b56af8af92e6)
> +  # However this means that libcusolver is not loadable by tensor flow. So we undo the split here.
> +  cudatoolkit_joined = symlinkJoin {

I think all derivation (or `stdenv.mkDerivation`?) attributes are forced to become environment variables in a generated build script.
