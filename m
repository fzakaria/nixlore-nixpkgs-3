From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Fri, 09 Aug 2019 20:56:21 +0000
Message-ID: <66242.rc312645436@nixpkgs.nixlore.dev>
In-Reply-To: <66242.rc312631181@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.rc312631181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r312645436
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1887,6 +1887,8 @@ in {
>  
>    pkginfo = callPackage ../development/python-modules/pkginfo { };
>  
> +  pre-commit = disabledIf isPy27 (toPythonModule (pkgs.gitAndTools.pre-commit));

I remember now, the application uses python3Packages, I can invert the logic..... and move pre-commit to being a python package, and then just do `toPythonApplication python3Packages.pre-commit` in the all-packages.nix.

But.... seeing as I don't have a reason to use it in this PR, i might remove the related changes altogether.
