From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 23 Sep 2019 06:24:57 +0000
Message-ID: <65041.rc326960319@nixpkgs.nixlore.dev>
In-Reply-To: <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r326960319
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -1,17 +1,88 @@
> [...]
>    linkFarm, symlinkJoin,
> -  utillinux, which }:
> +
> +  # ninja (https://ninja-build.org) must be available to run C++ extensions tests,
> +  ninja,
> +
> +  # dependencies for torch.utils.tensorboard
> +  tensorboardSupport ? true, pillow, six, future, tensorflow-tensorboard,

I suppose tensorflow is missing here?

```
error: undefined variable 'tensorflow' at /home/jethro/nix-config/nixpkgs/pkgs/development/python-modules/pytorch/default.nix:173:83
```
