From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Fri, 09 Aug 2019 20:51:47 +0000
Message-ID: <66242.rc312644196@nixpkgs.nixlore.dev>
In-Reply-To: <66242.rc312631181@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.rc312631181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r312644196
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

interesting... I was basing that off the gitAndTools.pre-commit package.....
