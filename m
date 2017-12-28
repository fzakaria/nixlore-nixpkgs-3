From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 09:22:55 +0000
Message-ID: <33123.rc158917623@nixpkgs.nixlore.dev>
In-Reply-To: <33123.rc158907789@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.rc158907789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158917623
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

Sorry.
You are right, those settings are unnecessary.
I delete those.

I found out ```CUDA_PATH``` is unnecessary when ```PATH``` has ```${cudatoolkit}/bin```. 
And I attempted building after delete those environment variables settings, and 
chainer could find cudnn.

```
>>> import chainer
>>> chainer.cuda.available
True
>>> chainer.cuda.cudnn_enabled
True
>>> 
```
