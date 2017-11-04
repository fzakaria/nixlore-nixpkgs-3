From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: 2.6.3 -> 3.9.1
Date: Sat, 04 Nov 2017 11:23:39 +0000
Message-ID: <29404.rc148928200@nixpkgs.nixlore.dev>
In-Reply-To: <29404.patch.aa548b424200@nixpkgs.nixlore.dev>
References: <29404@nixpkgs.nixlore.dev> <29404.patch.aa548b424200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29404#discussion_r148928200
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16568,6 +16572,30 @@ in {
>      };
>    };
>  
> +  pyobjc = if stdenv.isDarwin
> +    then callPackage ../development/python-modules/pyobjc {}
> +    else throw "pyobjc can only be built on Mac OS";
> +
> +  pyodbc = buildPythonPackage rec {

I think your rebase got mixed up. There is already a
```
pyodbc = callPackage ../development/python-modules/pyodbc { };
```
below. This results in an evaluation error:
```
error: attribute ‘pyodbc’ at /home/rycee/devel/nixpkgs/pkgs/top-level/python-packages.nix:16599:3 already defined at /home/rycee/devel/nixpkgs/pkgs/top-level/python-packages.nix:16579:3
```
