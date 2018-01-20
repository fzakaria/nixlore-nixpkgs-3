From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Sat, 20 Jan 2018 20:50:16 +0000
Message-ID: <31551.rc162793230@nixpkgs.nixlore.dev>
In-Reply-To: <31551.rc162778252@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev> <31551.rc162778252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#discussion_r162793230
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -49,7 +44,7 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
>      homepage = "https://developer.nvidia.com/cudnn";
> -    license = licenses.unfree;
> +    license = [ licenses.unfree licenses.bsd3 ];

IMHO just keeping the old `unfree` is fine. Then it looks ready to merge.
