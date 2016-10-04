From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Tue, 04 Oct 2016 15:47:24 +0000
Message-ID: <19222.rc81788296@nixpkgs.nixlore.dev>
In-Reply-To: <19222.patch.86dc8ad0fd65@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev> <19222.patch.86dc8ad0fd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#discussion_r81788296
X-GitHub-Login: matthewbauer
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

Shouldn't this be "postPatch" phase?
