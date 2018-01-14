From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Sun, 14 Jan 2018 17:59:29 +0000
Message-ID: <32438.rc161405206@nixpkgs.nixlore.dev>
In-Reply-To: <32438.patch.f1e165594363@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev> <32438.patch.f1e165594363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#discussion_r161405206
X-GitHub-Login: teh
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

Could the check failure be caused by group permissions? I think to use cuda you need to be in the video group? In any case disabling for the cuda case with comment is OK.
