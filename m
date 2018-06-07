From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Thu, 07 Jun 2018 13:41:03 +0000
Message-ID: <41628.rc193750140@nixpkgs.nixlore.dev>
In-Reply-To: <41628.patch.14771710733d@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev> <41628.patch.14771710733d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#discussion_r193750140
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
> @@ -3,33 +3,30 @@
> [...]
> +, grpcio
>  , markdown
>  , futures
>  }:
>  
> -# tensorflow is built from a downloaded wheel, because
> -# https://github.com/tensorflow/tensorboard/issues/719
> -# blocks buildBazelPackage.

Hi, Why do you drop the comment ? It is still downloaded as a wheel.
