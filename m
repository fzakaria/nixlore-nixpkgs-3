From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 05 Dec 2018 09:53:07 +0000
Message-ID: <51551.rc238995549@nixpkgs.nixlore.dev>
In-Reply-To: <51551.patch.0a427cc6cb26@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev> <51551.patch.0a427cc6cb26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#discussion_r238995549
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -639,8 +638,18 @@ in
>          ''
>          ${cfg.preStart}
>          ${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
> +
> +        # The nginx configuration test might have created log files as root,
> +        # make sure the nginx user/group can write to them.
> +        chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}

"chown" must be ran before "${cfg.package}/bin/nginx ... -t", otherwise an error will be observed. More details in https://github.com/NixOS/nixpkgs/pull/48875#pullrequestreview-167403437
or move ${cfg.preStart}

My example PreStart script to check permissions
```
test -d "${cfg.stateDir}" || mkdir -m 750 "${cfg.stateDir}"
test -d "${cfg.stateDir}/logs" || mkdir -m 750 -p "${cfg.stateDir}/logs"
test `stat -c %a:%U:%G "${cfg.stateDir}"` = "750:root:${cfg.group}" || (chmod 750 "${cfg.stateDir}" && chown root:${cfg.group} "${cfg.stateDir}")
test `stat -c %a:%U:%G "${cfg.stateDir}/logs"` = "750:root:${cfg.group}" || (chmod 750 "${cfg.stateDir}/logs" && chown root:${cfg.group} "${cfg.stateDir}/logs")
```
