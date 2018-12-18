From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Tue, 18 Dec 2018 13:53:08 +0000
Message-ID: <51235.rc242543791@nixpkgs.nixlore.dev>
In-Reply-To: <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev> <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#discussion_r242543791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -40,35 +47,33 @@ in {
> [...]
> -        test -f $configfile || {
> -          echo "nzbget.conf not found. Copying default config $cfgtemplate to $configfile"
> -          cp $cfgtemplate $configfile
> -          echo "Setting $configfile permissions to 0700 (needs to be written and contains plaintext credentials)"
> -          chmod 0700 $configfile
> +        if [ ! -d ${dataDir} ]; then
> +          echo "Creating nzbget data directory in ${dataDir}"
> +          mkdir -p ${dataDir}

The creation of the statedirectory should be offloaded to systemds `StateDirectory=`
