From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 01 Feb 2018 04:23:06 +0000
Message-ID: <34028.rc165257096@nixpkgs.nixlore.dev>
In-Reply-To: <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r165257096
X-GitHub-Login: ajarara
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

Huh.. this shouldn't have failed on me. 

Systemd output:
``` log
warning: the following units failed: matomo_setup_update.service

● matomo_setup_update.service
   Loaded: loaded (/nix/store/9f2hkvllc46vjp3x0h92vfnwljsf381g-unit-matomo_setup_update.service/matomo_setup_update.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2018-01-31 22:59:45 EST; 16s ago
  Process: 29211 ExecStartPre=/nix/store/wmg25rziv6zcm0hcr0q4wd1dzjqw7scj-unit-script/bin/matomo_setup_update-pre-start (code=exited, status=1/FAILURE)

Jan 31 22:59:45 jarmac.org systemd[1]: Starting matomo_setup_update.service...
Jan 31 22:59:45 jarmac.org matomo_setup_update-pre-start[29211]: Migrating from /var/lib/piwik to /var/lib/matomo
Jan 31 22:59:45 jarmac.org matomo_setup_update-pre-start[29211]: rmdir: failed to remove '/var/lib/piwik': No such file or directory
Jan 31 22:59:45 jarmac.org systemd[1]: matomo_setup_update.service: Control process exited, code=exited status=1
Jan 31 22:59:45 jarmac.org systemd[1]: Failed to start matomo_setup_update.service.
Jan 31 22:59:45 jarmac.org systemd[1]: matomo_setup_update.service: Unit entered failed state.
Jan 31 22:59:45 jarmac.org systemd[1]: matomo_setup_update.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```
I personally would not worry about this as it went away on retry, and there's no reason to suspect a race condition here.
