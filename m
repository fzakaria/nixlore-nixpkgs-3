From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: add buildPythonPackage.overridePythonPackage method.
Date: Tue, 21 Mar 2017 16:42:57 +0000
Message-ID: <24155.rc107208120@nixpkgs.nixlore.dev>
In-Reply-To: <24155.patch.7d21e69f751f@nixpkgs.nixlore.dev>
References: <24155@nixpkgs.nixlore.dev> <24155.patch.7d21e69f751f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24155#discussion_r107208120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27,7 +27,27 @@ let
>  
>    mkPythonDerivation = makeOverridable( callPackage ../development/interpreters/python/mk-python-derivation.nix {
>    });
> -  buildPythonPackage = makeOverridable (callPackage ../development/interpreters/python/build-python-package.nix {
> +

Note that this is basically a copy of `lib.makeOverrable`.
