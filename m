From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 22 Feb 2018 19:14:20 +0000
Message-ID: <34028.rc170063248@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165257096@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165257096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170063248
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -127,27 +139,33 @@ in {
> [...]
>        # Note that ${dataDir}/config/config.ini.php might contain the MySQL password.
>        preStart = ''
> +        # migrate data from piwik to matomo folder
> +        if [ -d ${deprecatedDataDir} ]; then
> +          echo "Migrating from ${deprecatedDataDir} to ${dataDir}"
> +          mv -T ${deprecatedDataDir} ${dataDir}
> +          rmdir ${deprecatedDataDir}
> +        fi

Tested it again, the `rmdir` is superfluous I think. Probably it's a leftover / merge error from before I discovered `mv -T`. Removed it now.
