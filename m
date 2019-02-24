From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 24 Feb 2019 10:04:11 +0000
Message-ID: <56255.rc259612540@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r259612540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -656,9 +655,15 @@ in
> [...]
> +        ${cfg.package}/bin/nginx -c ${configFile}/nginx.conf -p /tmp/.spool/nginx -t
>          '';
>        serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
> +        PermissionsStartOnly = true;

We probably should not introduce new instances of this: https://github.com/NixOS/nixpkgs/issues/53852
