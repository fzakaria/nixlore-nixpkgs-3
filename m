From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fenics: Fix and update
Date: Thu, 12 Mar 2020 01:12:31 +0000
Message-ID: <82356.rc391353619@nixpkgs.nixlore.dev>
In-Reply-To: <82356.patch.969cad37795b@nixpkgs.nixlore.dev>
References: <82356@nixpkgs.nixlore.dev> <82356.patch.969cad37795b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82356#discussion_r391353619
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2694,6 +2694,12 @@ in {
>  
>    ffmpeg-python = callPackage ../development/python-modules/ffmpeg-python { };
>  
> +  fenics = disabledIf isPy27 (callPackage ../development/libraries/science/math/fenics {
> +    inherit (pkgs) pkgconfig;

preference to use canonical name
```suggestion
    inherit (pkgs) pkg-config;
```
