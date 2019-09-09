From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 09 Sep 2019 15:05:46 +0000
Message-ID: <65041.rc322295144@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc321850571@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc321850571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r322295144
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,25 +1,50 @@
> -{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack }:
> +{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack
> +, mklSupport ? false, mkl ? null
> +}:

Please do! I would actually encourage you to try it out using https://github.com/stites/pytorch-world, which is where I am drafting all the work that is in this PR.

(Note that I'm just c/p-ing in PR dependencies, like magma, and will delete them as the nixpkgs-pin advances)
