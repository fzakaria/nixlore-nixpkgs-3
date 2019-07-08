From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: MACOSX_DEPLOYMENT_TARGET 10.10 -> 10.12
Date: Mon, 08 Jul 2019 21:33:53 +0000
Message-ID: <64458.rc301309822@nixpkgs.nixlore.dev>
In-Reply-To: <64458.patch.f1070eec27e8@nixpkgs.nixlore.dev>
References: <64458@nixpkgs.nixlore.dev> <64458.patch.f1070eec27e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64458#discussion_r301309822
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -32,7 +32,7 @@ in rec {
>      export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
>      export NIX_IGNORE_LD_THROUGH_GCC=1
>      stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
> -    export MACOSX_DEPLOYMENT_TARGET=10.10
> +    export MACOSX_DEPLOYMENT_TARGET=10.12
>      export SDKROOT=
>      export CMAKE_OSX_ARCHITECTURES=x86_64

I believe this is a no-op. CMAKE_OSX_ARCHITECTURES should be in cmakeFlags, not an env var. I believe this can be removed.
