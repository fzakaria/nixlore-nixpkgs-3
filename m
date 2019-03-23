From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 08:07:27 +0000
Message-ID: <58154.rc268386463@nixpkgs.nixlore.dev>
In-Reply-To: <58154.patch.a162d40806b1@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.patch.a162d40806b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268386463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, asynctest
> +, pytest_3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioresponses";
> +  version = "0.6.0";
> +  disabled = !(pythonAtLeast "3.5");

```suggestion
  disabled = pythonOlder "3.5";
```
