From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:29:03 +0000
Message-ID: <53416.rc327769383@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322039441@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322039441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327769383
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +            ${pythonEnv}/bin/python ${pkgs.funkwhale}/manage.py collectstatic --no-input
> +            if ! test -e ${cfg.dataDir}/createSuperUser.sh; then
> +              echo "#!/bin/sh
> +            
> +              set -a
> +              . ${funkwhaleEnvFile}
> +              set +a
> +              ${pythonEnv}/bin/python ${pkgs.funkwhale}/manage.py createsuperuser" > ${cfg.dataDir}/createSuperUser.sh

ok
