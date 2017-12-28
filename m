From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 07:38:42 +0000
Message-ID: <33123.rc158907789@nixpkgs.nixlore.dev>
In-Reply-To: <33123.patch.0184f60c1c20@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.patch.0184f60c1c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158907789
X-GitHub-Login: jtojnar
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

Are these three lines necessary? It builds fine for me without them.
