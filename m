From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyfribidi: fix build
Date: Sat, 22 Feb 2020 23:58:32 +0000
Message-ID: <80838.rc382950979@nixpkgs.nixlore.dev>
In-Reply-To: <80838.patch.a517238f9f16@nixpkgs.nixlore.dev>
References: <80838@nixpkgs.nixlore.dev> <80838.patch.a517238f9f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80838#discussion_r382950979
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfribidi/default.nix b/pkgs/development/python-modules/pyfribidi/default.nix
> @@ -1,21 +1,23 @@
> [...]
> +, six
>  }:
>  
>  buildPythonPackage rec {
>    version = "0.12.0";
>    pname = "pyfribidi";
> -  disabled = isPy3k || isPyPy;
> +  disabled = isPyPy;

```suggestion
  disabled = isPyPy || stdenv.cc.isClang;
```
quick and easy way to disable failing clang builds
