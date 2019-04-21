From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Sun, 21 Apr 2019 12:06:38 +0000
Message-ID: <51235.rc277165181@nixpkgs.nixlore.dev>
In-Reply-To: <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev> <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#discussion_r277165181
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -54,36 +61,25 @@ in {
> [...]
> +          echo "${cfg.configFile} not found. Copying default config $cfgtemplate to ${cfg.configFile}"
> +          install -m 0700 $cfgtemplate ${cfg.configFile}
>            echo "Setting temporary \$MAINDIR variable in default config required in order to allow nzbget to complete initial start"
>            echo "Remember to change this to a proper value once NZBGet startup has been completed"
> -          sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' $configfile
> -        }
> -        echo "Ensuring proper ownership of $datadir (${cfg.user}:${cfg.group})."
> -        chown -R ${cfg.user}:${cfg.group} $datadir

The systemd service has `PermissionsStartOnly = "true";` which means that everything executed in the `preStart` is run as root, including the `install` call. Since you have taken out the call to `chown` everything would be owned by root.
