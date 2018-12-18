From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Tue, 18 Dec 2018 13:53:53 +0000
Message-ID: <51235.rc242544061@nixpkgs.nixlore.dev>
In-Reply-To: <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev> <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#discussion_r242544061
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -40,35 +47,33 @@ in {
> [...]
>            echo "Remember to change this to a proper value once NZBGet startup has been completed"
> -          sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' $configfile
> -        }
> -        echo "Ensuring proper ownership of $datadir (${cfg.user}:${cfg.group})."
> -        chown -R ${cfg.user}:${cfg.group} $datadir
> +          sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' ${cfg.configFile}
> +        fi
> +        echo "Ensuring proper ownership of ${dataDir} (${cfg.user}:${cfg.group})."

`StateDirectoryMode=` takes care of that.
