From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Sat, 23 Dec 2017 23:20:14 +0000
Message-ID: <32438.rc158590820@nixpkgs.nixlore.dev>
In-Reply-To: <32438.patch.f1e165594363@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev> <32438.patch.f1e165594363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#discussion_r158590820
X-GitHub-Login: orivej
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
> +  doCheck = false; # for some unknown reason doesn't detect cuda if run from builder user

Do the tests have to be disabled for `pytorchWithoutCuda` too?
