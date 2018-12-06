From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Thu, 06 Dec 2018 13:03:36 +0000
Message-ID: <51551.rc239443865@nixpkgs.nixlore.dev>
In-Reply-To: <51551.rc238995549@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev> <51551.rc238995549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#discussion_r239443865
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

@delroth i have no deprecation in PR.
