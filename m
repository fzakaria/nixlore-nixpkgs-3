From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Tue, 18 Dec 2018 13:53:07 +0000
Message-ID: <51235.rc242543782@nixpkgs.nixlore.dev>
In-Reply-To: <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev> <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#discussion_r242543782
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -40,35 +47,33 @@ in {
> [...]
> -          chmod 0700 $configfile
> +        if [ ! -d ${dataDir} ]; then
> +          echo "Creating nzbget data directory in ${dataDir}"
> +          mkdir -p ${dataDir}
> +        fi
> +        if [ ! -f ${cfg.configFile} ]; then
> +          echo "${cfg.configFile} not found. Copying default config $cfgtemplate to ${cfg.configFile}"
> +          cp $cfgtemplate ${cfg.configFile}

use install instead of cp, to specify permission bits while copying.
