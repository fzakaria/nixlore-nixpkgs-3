From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 14:55:42 +0000
Message-ID: <65724.rc310169566@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc310127742@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc310127742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310169566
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

Cool. I'll use `disabledIf (isPyPy || !isPy3k)`.

What about the arguments to override? Should I pass `python3Packages = self`? For comparison, in `opencv`s' `toPythonModule`, an argument named `pythonPackages = self` is always passed. AFAIK, only old versions of opencv support _only_ Python2 so does it mean that in NixOS, _all_ compiled versions of opencv use Python2 by default?.

I tried renaming `sequoia`'s `python3Packages` to `pythonPackages` and pass `pythonPackages = self`, just like in `opencv`'s. But then, `nix-build -A sequoia` started using Python2's packages.. I could override that in `all-packages.nix` as well, just like [`afew`](https://github.com/NixOS/nixpkgs/blob/e7e24af6eeaaa3361eadc91d8e07b4812f346cd2/pkgs/top-level/all-packages.nix#L495) does, but It seems kind of weird..
