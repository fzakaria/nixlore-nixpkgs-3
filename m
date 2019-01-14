From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Mon, 14 Jan 2019 16:47:36 +0000
Message-ID: <24476.rc247569251@nixpkgs.nixlore.dev>
In-Reply-To: <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r247569251
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -415,19 +415,39 @@ in
> [...]
> +        ${cfg.package}/bin/nginx -t -c ${configFile} -p ${cfg.stateDir}
> +
> +        # Check if the package changed
> +        if [[ `readlink /run/nginx/package` != ${cfg.package} ]]; then
> +          # If it changed, we need to restart nginx. So we kill nginx
> +          # gracefully. We can't send a restart to systemd while in the
> +          # reload script. Nginx will be restarted by systemd automatically.
> +          ${pkgs.coreutils}/bin/kill -QUIT $MAINPID

I'd like this to respect `restartIfChanged` option
