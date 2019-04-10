From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nltk: 3.2.5 -> 3.4
Date: Wed, 10 Apr 2019 14:03:57 +0000
Message-ID: <59204.rc273977352@nixpkgs.nixlore.dev>
In-Reply-To: <59204.patch.6dee8a1dee39@nixpkgs.nixlore.dev>
References: <59204@nixpkgs.nixlore.dev> <59204.patch.6dee8a1dee39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59204#discussion_r273977352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -1,15 +1,16 @@
> [...]
> +, singledispatch }:
>  
>  buildPythonPackage rec {
> -  version = "3.2.5";
> +  version = "3.4";
>    pname = "nltk";
>  
>    src = fetchurl {

```suggestion
  src = fetchPypi {
```
