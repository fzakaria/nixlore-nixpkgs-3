From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Tue, 23 Jan 2018 23:30:03 +0000
Message-ID: <34198.rc163410606@nixpkgs.nixlore.dev>
In-Reply-To: <34198.patch.fffd72cb5668@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.patch.fffd72cb5668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163410606
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>  
>    # Stop build scripts from searching global include paths
>    LSOF_INCLUDE = "${stdenv.cc.libc}/include";
> -  configurePhase = "./Configure -n ${dialect}";
> +  configurePhase = "LINUX_CONF_CC=${buildPackages.stdenv.cc}/bin/cc LSOF_CC=$CC LSOF_AR=\"$AR cr\" LSOF_RANLIB=$RANLIB ./Configure -n ${dialect}";

Can use `$CC_FOR_BUILD` for the first one. Probably easier to read (if not identical semantics) with exports and a multi-line string?
