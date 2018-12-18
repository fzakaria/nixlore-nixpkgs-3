From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Tue, 18 Dec 2018 13:55:34 +0000
Message-ID: <51235.rc242544632@nixpkgs.nixlore.dev>
In-Reply-To: <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev> <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#discussion_r242544632
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -40,35 +47,33 @@ in {
> [...]
> -          sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' $configfile
> -        }
> -        echo "Ensuring proper ownership of $datadir (${cfg.user}:${cfg.group})."
> -        chown -R ${cfg.user}:${cfg.group} $datadir
> +          sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' ${cfg.configFile}
> +        fi
> +        echo "Ensuring proper ownership of ${dataDir} (${cfg.user}:${cfg.group})."
> +        chown -R ${cfg.user}:${cfg.group} ${dataDir}

This is being taken care of by `StateDirectory=`:

> If the specified directories already exist and their owning user or group do not match the configured ones, all files and directories below the specified directories as well as the directories themselves will have their file ownership recursively changed to match what is configured.
