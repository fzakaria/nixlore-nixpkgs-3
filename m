From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Fri, 08 Jun 2018 06:41:49 +0000
Message-ID: <41628.rc193965056@nixpkgs.nixlore.dev>
In-Reply-To: <41628.rc193750140@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev> <41628.rc193750140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#discussion_r193965056
X-GitHub-Login: jyp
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

I thought this was incorrect due to 'tensorflow' being mentioned instead of 'tensorboard'. Looks like I was wrong.
