From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: workaround tensorboard collision due to upstream pip hack
Date: Thu, 02 Aug 2018 23:08:06 +0000
Message-ID: <44381.rc207401014@nixpkgs.nixlore.dev>
In-Reply-To: <44381.patch.fd0c467f9671@nixpkgs.nixlore.dev>
References: <44381@nixpkgs.nixlore.dev> <44381.patch.fd0c467f9671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44381#discussion_r207401014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -61,14 +61,21 @@ in buildPythonPackage rec {
> [...]
>    # patchelf --shrink-rpath will remove the cuda libraries.
>    postFixup = let
>      rpath = stdenv.lib.makeLibraryPath
>        ([ stdenv.cc.cc.lib zlib ] ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn nvidia_x11 ]);
> -  in
> -  lib.optionalString (stdenv.isLinux) ''
> +  in ''
> +    rm $out/bin/tensorboard $out/bin/.tensorboard-wrapped

Can we also just do `rm $out/bin/tensorboard` in `postInstall`?
