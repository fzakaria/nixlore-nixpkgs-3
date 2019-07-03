From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sauce-connect: 4.5.1 -> 4.5.4
Date: Wed, 03 Jul 2019 19:18:14 +0000
Message-ID: <64261.rc300118174@nixpkgs.nixlore.dev>
In-Reply-To: <64261.patch.7d84dd91a566@nixpkgs.nixlore.dev>
References: <64261@nixpkgs.nixlore.dev> <64261.patch.7d84dd91a566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64261#discussion_r300118174
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -4,18 +4,18 @@ with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "sauce-connect-${version}";
> -  version = "4.5.1";
> +  version = "4.5.4";
>  
>    src = fetchurl (

maybe bring in the hostPlatform namespace so you can use just "system" instead of that long path?
```suggestion
   src = with stdenv.hostPlatform; fetchurl (
```
