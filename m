From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nanotime: init at 0.5.2
Date: Mon, 21 Jan 2019 05:06:58 +0000
Message-ID: <54399.rc249326151@nixpkgs.nixlore.dev>
In-Reply-To: <54399.rc249311544@nixpkgs.nixlore.dev>
References: <54399@nixpkgs.nixlore.dev> <54399.rc249311544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54399#discussion_r249326151
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanotime/default.nix b/pkgs/development/python-modules/nanotime/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "nanotime";
> +  version = "0.5.2";
> +
> +  src = fetchPypi {

Done but tests fail: https://github.com/jbenet/nanotime/issues/2

This is an really old package, but required as a dependency by dvc: https://github.com/NixOS/nixpkgs/issues/49438

So I just disable the tests for now.
