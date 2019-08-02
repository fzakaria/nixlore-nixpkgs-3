From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 13:49:09 +0000
Message-ID: <65724.rc310139626@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc310127742@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc310127742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310139626
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4657,6 +4657,10 @@ in {
>  
>    seqdiag = callPackage ../development/python-modules/seqdiag { };
>  
> +  sequoia = toPythonModule (pkgs.sequoia.override {
> +    pythonSupport = true;

Yes, `disabledIf (isPyPy || !isPy3k) toPythonModule ...` should be sufficient.

There are indeed a lot of options. Packaging is difficult, so we try to simplify it with builders for specific ecosystems. Not everything fits in, e.g. polyglot packages like these that provide bindings. As we gain more experience with packaging such packages we can start documenting best practices regarding those as well and try to converge the existing expressions to conform to those best practices.

Last week I looked at how the package set changed in the last 5 or so years. Back then, many Python packages were defined in `all-packages.nix`. Sometimes they were Python 2, and sometimes a Python 3 version. Bindings were generated sometimes, and if they were, you had to figure out yourself for which Python version they were built and hope they were actually compatible. We've come a long way since but there's definitely room for improvement!
