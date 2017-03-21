From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: add buildPythonPackage.overridePythonPackage method.
Date: Tue, 21 Mar 2017 16:40:51 +0000
Message-ID: <24155.rc107207590@nixpkgs.nixlore.dev>
In-Reply-To: <24155.patch.498c59571dd1@nixpkgs.nixlore.dev>
References: <24155@nixpkgs.nixlore.dev> <24155.patch.498c59571dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24155#discussion_r107207590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -546,6 +546,26 @@ All parameters from `mkDerivation` function are still supported.
> [...]
> +
> +```nix
> +with import <nixpkgs> {};
> +
> +(let
> +  python = let
> +    packageOverrides = self: super: {
> +      pandas = super.pandas.overridePythonPackage(old: {name="foo";});

A more practical example:

```
pandas = super.pandas.overridePythonPackage(old: rec {
  version = "0.19.1";
  src =  super.fetchPypi {
    pname = "pandas";
    inherit version;
    sha256 = "08blshqj9zj1wyjhhw3kl2vas75vhhicvv72flvf1z3jvapgw295";
  };
});
```
