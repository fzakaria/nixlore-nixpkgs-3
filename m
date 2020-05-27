From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Wed, 27 May 2020 16:16:06 +0000
Message-ID: <88456.rc431269926@nixpkgs.nixlore.dev>
In-Reply-To: <88456@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#discussion_r431269926
X-GitHub-Login: jonringer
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

I would move disabled logic into the expression
```suggestion
  pre-commit = callPackage ../development/python-modules/pre-commit { };
```
