From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Wed, 01 Aug 2018 14:02:48 +0000
Message-ID: <44303.rc206891336@nixpkgs.nixlore.dev>
In-Reply-To: <44303.rc206888223@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev> <44303.rc206888223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#discussion_r206891336
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -185,6 +188,10 @@ in
>        after = [ "network.target" ];
>  
>        preStart = ''
> +        # Delete the existing base directory, if any
> +        # (we don't want remainders of old configuration!)
> +        rm -rf ${cfg.baseDir}

Right, it would, and it's definitely not wanted.
