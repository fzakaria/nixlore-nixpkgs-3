From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Tue, 04 Oct 2016 21:51:01 +0000
Message-ID: <19222.rc81861995@nixpkgs.nixlore.dev>
In-Reply-To: <19222.rc81776710@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev> <19222.rc81776710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#discussion_r81861995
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

@Mic92, thanks for pointing it out. Actually, I was not sure about the purpose of that line, but now @adnelson's comment below made it a bit more clear.

By assigning no value, it defaults to '/usr/include', and it makes it successfully compiled on OS X.

Is compiling with a header file outside of nix world a bad practice? If so, I should find out another way.
