From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: add buildPythonPackage.overridePythonPackage method.
Date: Wed, 22 Mar 2017 09:11:06 +0000
Message-ID: <24155.rc107361325@nixpkgs.nixlore.dev>
In-Reply-To: <24155.rc107207590@nixpkgs.nixlore.dev>
References: <24155@nixpkgs.nixlore.dev> <24155.rc107207590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24155#discussion_r107361325
X-GitHub-Login: FRidh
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

I can use `.overridePythonPackage` inside say `python-packages.nix` but not in a separate `shell.nix`.
