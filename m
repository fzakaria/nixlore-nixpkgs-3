From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Sat, 26 Jan 2019 11:52:17 +0000
Message-ID: <54231.rc251197254@nixpkgs.nixlore.dev>
In-Reply-To: <54231.patch.c0070fc0e078@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.patch.c0070fc0e078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r251197254
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -692,6 +692,8 @@ in {
>  
>    python-utils = callPackage ../development/python-modules/python-utils { };
>  
> +  pythonparser = disabledIf (pythonAtLeast "3.7") (callPackage ../development/python-modules/pythonparser { });

```suggestion
  pythonparser = callPackage ../development/python-modules/pythonparser { };
```
Where do you get this info from? You should instead add `disabled = ...` inside the expression.
