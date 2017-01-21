From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: init module
Date: Sat, 21 Jan 2017 00:12:44 +0000
Message-ID: <19363.rc97180333@nixpkgs.nixlore.dev>
In-Reply-To: <19363.rc97149881@nixpkgs.nixlore.dev>
References: <19363@nixpkgs.nixlore.dev> <19363.rc97149881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19363#discussion_r97180333
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
> @@ -0,0 +1,211 @@
> [...]
> +          cp -f ${configFile} ${cfg.stateDir}/custom/conf/app.ini
> +          KEY=$(head -c 16 /dev/urandom | tr -dc A-Za-z0-9)
> +          sed -i "s,#secretkey#,$KEY,g" ${cfg.stateDir}/custom/conf/app.ini
> +        ''}
> +
> +        # update all hooks' binary paths
> +        HOOKS=$(find ${cfg.repositoryRoot} -mindepth 4 -maxdepth 4 -type f -wholename "*git/hooks/*")
> +        sed -ri 's,/nix/store/[a-z0-9.-]+/bin/gogs,${pkgs.gogs.bin}/bin/gogs,g' $HOOKS

Do these have to be absolute paths? Otherwise I would suggest this:

```
systemd.services.gogs.path = [ "${pkgs.gogs.bin}/bin" ];
```
