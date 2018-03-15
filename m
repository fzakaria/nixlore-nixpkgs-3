From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: Enable building on Darwin
Date: Thu, 15 Mar 2018 00:55:31 +0000
Message-ID: <37046.rc174652368@nixpkgs.nixlore.dev>
In-Reply-To: <37046.patch.6c419c215cfe@nixpkgs.nixlore.dev>
References: <37046@nixpkgs.nixlore.dev> <37046.patch.6c419c215cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37046#discussion_r174652368
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv
> +, lib
> +, pkgs
> +, buildPythonPackage
> +, nose
> +, scipy
> +, nativeXgboost ? pkgs.xgboost

Instead of using `pkgs` here just get `xgboost` as an argument...
