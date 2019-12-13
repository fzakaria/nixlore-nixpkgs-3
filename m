From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueberzug: init at 18.1.5
Date: Fri, 13 Dec 2019 03:23:54 +0000
Message-ID: <75442.rc357471445@nixpkgs.nixlore.dev>
In-Reply-To: <75442.patch.b769e338328b@nixpkgs.nixlore.dev>
References: <75442@nixpkgs.nixlore.dev> <75442.patch.b769e338328b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75442#discussion_r357471445
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5328,6 +5328,8 @@ in {
>  
>    uarray = callPackage ../development/python-modules/uarray { };
>  
> +  ueberzug = callPackage ../development/python-modules/ueberzug { };

to avoid a python package of the same name colliding with your package
```suggestion
  ueberzug = callPackage ../development/python-modules/ueberzug {
    inherit (pkgs.xorg) libX11 libXext;
  };
```
