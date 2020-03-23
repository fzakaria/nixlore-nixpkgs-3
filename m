From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.rope: disable for Python>=3.8
Date: Mon, 23 Mar 2020 05:49:46 +0000
Message-ID: <83009.rc396224802@nixpkgs.nixlore.dev>
In-Reply-To: <83009.patch.3d0410e769bc@nixpkgs.nixlore.dev>
References: <83009@nixpkgs.nixlore.dev> <83009.patch.3d0410e769bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83009#discussion_r396224802
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -1,9 +1,11 @@
> -{ stdenv, buildPythonPackage, fetchPypi, nose }:
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, nose }:
>  
>  buildPythonPackage rec {
>    pname = "rope";
>    version = "0.14.0";
>  
> +  disabled = !pythonOlder "3.8";  # 0.17 should support Python 3.8

```suggestion
  disabled = pythonAtLeast "3.8";  # 0.17 should support Python 3.8
```
