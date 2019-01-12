From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyment: init at 0.3.3
Date: Sat, 12 Jan 2019 12:54:47 +0000
Message-ID: <53830.rc247312190@nixpkgs.nixlore.dev>
In-Reply-To: <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
References: <53830@nixpkgs.nixlore.dev> <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53830#discussion_r247312190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyment/default.nix b/pkgs/development/python-modules/pyment/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "Pyment";
> +  version = "0.3.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "Pyment";
    inherit version;
```
