From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Sat, 10 Aug 2019 10:48:57 +0000
Message-ID: <61438.rc312698958@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc312598155@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc312598155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r312698958
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/3.5.nix b/pkgs/development/tools/parsing/antlr/3.5.nix
> @@ -1,18 +1,23 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "antlr-${version}";
> +  pname = "antlr";
>    version = "3.5.2";
> -  src = fetchurl {
> -    url ="https://www.antlr3.org/download/antlr-${version}-complete.jar";
> +  jar = fetchurl {

This includes the antlr libraries in the package output, which are not currently present in `antlr 3.5.nix`

My initial approach was to add a new package `libantlr3cpp` that exposes the libs only, and @aanderse [suggested to modify the existing package](https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306251757) instead! 

I'll separate the change out into its own commit
