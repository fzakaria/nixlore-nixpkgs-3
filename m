From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Tue, 04 Oct 2016 23:18:23 +0000
Message-ID: <19222.rc81874119@nixpkgs.nixlore.dev>
In-Reply-To: <19222.rc81788296@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev> <19222.rc81788296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#discussion_r81874119
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
> @@ -22,12 +25,14 @@ stdenv.mkDerivation rec {
>    };
>  
>    unpackPhase = "tar xvjf $src; cd lsof_*; tar xvf lsof_*.tar; sourceRoot=$( echo lsof_*/); ";
> +  
> +  patches = [ ./dfile.patch ];
>  
> -  preBuild = "sed -i Makefile -e 's/^CFGF=/&	-DHASIPv6=1/;';";
> +  preBuild = "sed -i Makefile -e 's/^CFGF=/&	-DHASIPv6=1/;' -e s/-lcurses/-lncurses/ ;";

@Mic92, I found the same thing. Unless postConfigure is turned on, preBuild seems to be the only reasonable place for this line.
