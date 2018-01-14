From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Sun, 14 Jan 2018 19:04:05 +0000
Message-ID: <32438.rc161406815@nixpkgs.nixlore.dev>
In-Reply-To: <32438.rc161405206@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev> <32438.rc161405206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#discussion_r161406815
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -1,38 +1,47 @@
> [...]
>  
> -  preConfigure = ''
> -    export NO_CUDA=1
> +  checkPhase = ''
> +    ${stdenv.shell} test/run_test.sh
>    '';
>  
> +  doCheck = !cudaSupport; # for some unknown reason doesn't detect cuda if run from builder user

Well, I'm not sure. Users working with Cuda on my machine don't belong to video group. DISPLAY variable doesn't make any difference too.
Permissions for nvidia device are as follows:

> % ls /dev/nvidia0 -l                                                                                                                                 
> crw-rw-rw- 1 root root 195, 0 jan 14 18:35 /dev/nvidia0
