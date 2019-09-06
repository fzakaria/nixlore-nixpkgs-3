From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Fri, 06 Sep 2019 23:22:38 +0000
Message-ID: <68014.rc321939193@nixpkgs.nixlore.dev>
In-Reply-To: <68014.r285136735@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.r285136735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r321939193
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, substituteAll, bash, autoPatchelfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mkldnn";

It looks like as of release 1.0, Intel is renaming the library to `dnnl`: https://github.com/intel/mkl-dnn#deep-neural-network-library-dnnl

Perhaps we should update the `pname` and top-level attrname to match?
