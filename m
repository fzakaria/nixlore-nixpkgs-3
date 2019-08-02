From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 13:21:07 +0000
Message-ID: <65724.rc310127742@nixpkgs.nixlore.dev>
In-Reply-To: <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310127742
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

`python3Packages = python.pkgs;`

How about Python 2 or PyPy? Is it supported? if not, check the `disabledIf` in this file.
