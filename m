From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Fri, 09 Aug 2019 20:07:08 +0000
Message-ID: <66242.rc312631181@nixpkgs.nixlore.dev>
In-Reply-To: <66242.patch.393ae6ffda6f@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.patch.393ae6ffda6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r312631181
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1887,6 +1887,8 @@ in {
>  
>    pkginfo = callPackage ../development/python-modules/pkginfo { };
>  
> +  pre-commit = disabledIf isPy27 (toPythonModule (pkgs.gitAndTools.pre-commit));

I'm seeing support here for python 2.7 https://github.com/pre-commit/pre-commit/blob/v1.18.0/setup.cfg#L38
