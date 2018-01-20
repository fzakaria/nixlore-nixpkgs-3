From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Sat, 20 Jan 2018 17:23:46 +0000
Message-ID: <31551.rc162788062@nixpkgs.nixlore.dev>
In-Reply-To: <31551.rc162778252@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev> <31551.rc162778252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#discussion_r162788062
X-GitHub-Login: lukeadams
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

That's just the license in the Dockerfiles repo, which I now realize is _definitely_ not the cudnn license. [It looks like this is the actual license on the NVIDIA site.](http://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html)
I can add the license to licenses.nix, something like
```
nvidia-cudnn = {
  fullName  = "NVIDIA SOFTWARE LICENSE AGREEMENT for cuDNN";
  url       = "http://docs.nvidia.com/deeplearning/sdk/pdf/cuDNN-SLA.pdf";
  free      = false;
};
```

[`cudnn` and friends have been posted to AUR with license proprietary](https://aur.archlinux.org/packages/cudnn6/)
