From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 13:32:11 +0000
Message-ID: <65724.rc310132597@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc310127742@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc310127742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310132597
X-GitHub-Login: doronbehar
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

sequoia is not available in PyPi and is not supposed to be supported by Python 2. I've encountered `disabledIf` in the `opencv` definitions. There, the variable passed to the derivation is named `pythonPackages`, not `python3Packages`. Should I switch to that as well? Another question: should I disable `isPyPy` **and** `isPy27` with `disabledIf`? Or would it be better to not pass this variable but only pass and use `python3Packages = python.pkgs;` in `sequoia`'s `default.nix`. There seem to be so many options..
