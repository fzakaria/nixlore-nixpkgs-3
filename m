From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Wed, 25 Dec 2019 13:25:56 +0000
Message-ID: <76233.rc361312376@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360863426@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360863426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r361312376
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
>      homepage = "https://developer.nvidia.com/cudnn";
> -    license = licenses.unfree;

With the organization as it is now that seems not to be possible. Hydra can only build packages that are not marked `unfree`. If PyTorch needs an `unfree` package as input it can't be built by hydra. Moreover,  there is still the problem that fixing `RPATH` in the CUDA libs is formally a violation of the EULA as it modifies the binary.
