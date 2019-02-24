From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 24 Feb 2019 02:08:19 +0000
Message-ID: <56255.rc259600314@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r259600314
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -638,9 +637,15 @@ in
>        preStart =
>          ''
>          ${cfg.preStart}
> -        ${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
> +        test -d /tmp/.spool/nginx/logs || mkdir -p -m 750 /tmp/.spool/nginx/logs
> +        ${cfg.package}/bin/nginx -c ${configFile} -p /tmp/.spool/nginx -t

Instead of fixing permissions of files created by "nginx -t", we can run "nginx -t" with temp spool dir.
