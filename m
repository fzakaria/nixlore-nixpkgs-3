From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueberzug: init at 18.1.5
Date: Tue, 10 Dec 2019 21:30:57 +0000
Message-ID: <75442.rc356288049@nixpkgs.nixlore.dev>
In-Reply-To: <75442.patch.b769e338328b@nixpkgs.nixlore.dev>
References: <75442@nixpkgs.nixlore.dev> <75442.patch.b769e338328b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75442#discussion_r356288049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5328,6 +5328,8 @@ in {
>  
>    uarray = callPackage ../development/python-modules/uarray { };
>  
> +  ueberzug = callPackage ../tools/graphics/ueberzug { };

if the package is good about dependency management, then I would move the expression into python-modules, then kept everything else is the same.

Otherwise:
```suggestion
  ueberzug = toPythonModule( callPackage ../tools/graphics/ueberzug { } );
```
