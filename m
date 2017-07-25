From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: 5.6 -> 5.8
Date: Tue, 25 Jul 2017 10:29:30 +0000
Message-ID: <27636.rc129268410@nixpkgs.nixlore.dev>
In-Reply-To: <27636.patch.189bba047e04@nixpkgs.nixlore.dev>
References: <27636@nixpkgs.nixlore.dev> <27636.patch.189bba047e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27636#discussion_r129268410
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
> @@ -3,13 +3,13 @@
>  , makeWrapper, callPackage, self, gdbm, db
>  , python-setup-hook
>  # For the Python package set
> -, pkgs, packageOverrides ? (self: super: {})
> +, pkgs, pythonPackages, packageOverrides ? (self: super: {})

The packages set is an attribute of the interpreter, `python`. Please use that instead.
