From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Wed, 23 Aug 2017 12:34:51 +0000
Message-ID: <28476.rc134738297@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134568642@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134568642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134738297
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +          -Djava.awt.headless=true \
> +          -verbose:gc \
> +          -jar ${pkgs.airsonic}/webapps/airsonic.war
> +      '';
> +
> +      preStart = ''
> +        # Install transcoders.
> +        ${pkgs.coreutils}/bin/rm -rf ${cfg.home}/transcode ; \

Agreed, this whole module was a copy/paste of subsonic service. I stopped futzing once I got the thing to run. Refactored this whole script. No reason for the bash -c hack either. toString returns a space separated string from an array which is exactly what for needs as an input. I think it had the ridiculous IGNORED_FIRST_ARG because the first argument to a script is the script name itself, which doesn't exist and since it was using $@ it needed something before the actual list.
