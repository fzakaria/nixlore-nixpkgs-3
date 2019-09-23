From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 23 Sep 2019 14:39:04 +0000
Message-ID: <65041.rc327152783@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc326960319@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc326960319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r327152783
X-GitHub-Login: stites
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

Oops! tensorflow should have been removed from [line 173](https://github.com/NixOS/nixpkgs/pull/65041/files#diff-84b29016f8c93846ea69f3885d709770R173) -- done!
