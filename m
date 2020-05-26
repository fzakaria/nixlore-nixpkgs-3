From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Tue, 26 May 2020 11:03:55 +0000
Message-ID: <88456.rc430330637@nixpkgs.nixlore.dev>
In-Reply-To: <88456.rc430327851@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev> <88456.rc430327851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#discussion_r430330637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2406,7 +2406,7 @@ in {
>  
>    pkginfo = callPackage ../development/python-modules/pkginfo { };
>  
> -  pre-commit = callPackage ../development/python-modules/pre-commit { };
> +  pre-commit = disabledIf isPy27 (callPackage ../development/python-modules/pre-commit { });

Well spotted, but it's OK here. The idea is that importable modules are in this file. Apparently pre-commit is also used that way, so that's why it is here *as well*.
