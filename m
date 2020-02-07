From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: 2.2.3 -> 2020-01-29
Date: Fri, 07 Feb 2020 18:33:30 +0000
Message-ID: <78943.rc376541849@nixpkgs.nixlore.dev>
In-Reply-To: <78943.patch.422108c80216@nixpkgs.nixlore.dev>
References: <78943@nixpkgs.nixlore.dev> <78943.patch.422108c80216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78943#discussion_r376541849
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
> @@ -1,11 +1,13 @@
> -{stdenv, fetchurl, scons, zlib, SDL, lua5_1, pkgconfig}:
> +{stdenv, fetchFromGitHub, scons, zlib, SDL, lua5_1, pkgconfig}:
>  
>  stdenv.mkDerivation {
> -  name = "fceux-2.2.3";
> +  name = "fceux-2.2.3-20200129";

Until the next stable release we should use the following scheme ([source](https://nixos.org/nixpkgs/manual/#sec-package-naming)):
```nix
pname = "fceux-unstable";
version = "2020-01-29";
```
