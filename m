From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 06 Sep 2019 18:08:04 +0000
Message-ID: <65041.rc321850571@nixpkgs.nixlore.dev>
In-Reply-To: <65041.patch.2947c23d21f4@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.patch.2947c23d21f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r321850571
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,25 +1,50 @@
> -{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack }:
> +{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack
> +, mklSupport ? false, mkl ? null
> +}:

You could also pick up mkl-dnn (USE_MKLDNN=ON) and protobuf (BUILD_CUSTOM_PROTOBUF=0) directly from Nix, which should reduce build time and improve interoperability between it and other Nix built libraries.
