From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Thu, 06 Oct 2016 13:29:26 +0000
Message-ID: <19222.rc82187813@nixpkgs.nixlore.dev>
In-Reply-To: <19222.rc81785467@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev> <19222.rc81785467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#discussion_r82187813
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
> @@ -22,12 +25,14 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  preBuild = "sed -i Makefile -e 's/^CFGF=/&	-DHASIPv6=1/;';";
> +  preBuild = "sed -i Makefile -e 's/^CFGF=/&	-DHASIPv6=1/;' -e s/-lcurses/-lncurses/ ;";
> 
>    configurePhase = ''
>      # Stop build scripts from searching global include paths
> -    export LSOF_INCLUDE=/$(md5sum <(echo $name) | awk '{print $1}')
> +    # export LSOF_INCLUDE=/$(md5sum <(echo $name) | awk '{print $1}')

Oops, 'stdenv.libc' is missing on linux. Now I changed it to 'stdenv.cc.libc'.
