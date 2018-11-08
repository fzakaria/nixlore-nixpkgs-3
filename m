From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 16:34:59 +0000
Message-ID: <49676.rc231968908@nixpkgs.nixlore.dev>
In-Reply-To: <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r231968908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, six
> +, enum34
> +, absl-py
> +, tensorflow
> +, withTensorflow ? true

This is pointless. If one (does not) want Tensorflow, they will need to override this expression. In that case they might as well use `overridePythonAttrs`. Tensorflow is an optional dependency, so if someone wants to use this package in conjunction with tensorflow, they can just add both to the environment, no overriding necessary at all!
