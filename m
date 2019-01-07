From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 22:55:07 +0000
Message-ID: <53599.rc245826617@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.e77c10db63af@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.e77c10db63af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245826617
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +buildPythonPackage rec {
> +  pname = "pylev";
> +  version = "1.3.0";
> +
> +  src = fetchPypi {

I'm not seeing the test in pypi tarball. I don't think we should go through any trouble to get it though.

So the `checkPhase` should be disabled with

```nix
doCheck = false;
```
