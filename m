From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Wed, 17 Feb 2021 00:51:28 +0000
Message-ID: <76233.rc577244439@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360863426@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360863426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r577244439
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
>      homepage = "https://developer.nvidia.com/cudnn";
> -    license = licenses.unfree;

Does conda have a special exception from NVIDIA? Their binary patching is every bit as intrusive as what we'd be doing: https://docs.conda.io/projects/conda-build/en/latest/resources/make-relocatable.html#making-packages-relocatable
If they're redistributing patchelf'd binaries, I see no reason why we can't.
