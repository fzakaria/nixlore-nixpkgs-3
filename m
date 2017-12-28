From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 08:36:17 +0000
Message-ID: <33123.rc158912691@nixpkgs.nixlore.dev>
In-Reply-To: <33123.rc158907789@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.rc158907789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158912691
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    numpy
> +    six
> +    wheel
> +  ];
> +
> +  CUDA_PATH = "${cudatoolkit}";
> +  CFLAGS = "-I ${cudnn}/include -I ${nccl}/include";
> +  LDFLAGS = "-L ${cudnn}/lib -L ${nccl}/lib";

The official document prefers to use pip installing and set envs with 'export'.
I'm worrying those environment values are needed in python phase.
I think Nix will not add CFLAGS and LDFLAGS to python.

Actually, those checks are in python.
https://github.com/cupy/cupy/blob/06e84b561aeba2d4abc5342fe5a7c1da894a436b/install/build.py#L33
https://github.com/cupy/cupy/blob/df93794d685560ac6f44b23528e81eb501e7871c/cupy_setup_build.py#L250
