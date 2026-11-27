From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 15:55:45 +0000
Message-ID: <574920.rc4721413228@nixpkgs.nixlore.dev>
In-Reply-To: <574920.rc4721118633@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.rc4721118633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4721413228
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127155545.mKuL692wCkY6AoZF3yBt6Ih7jxjXksRLQSL-Bmt1kt0@z>

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -648,10 +773,138 @@ in
> [...]
> +          admin-json = format.generate "admin.json" (recursiveUpdate cfg.admin credentials_systemd.admin);
> +        in
> +        ''
> +          ${pkgs.coreutils}/bin/rm -rf ${cfg.admin_config_dir}
> +          ${pkgs.coreutils}/bin/mkdir ${cfg.admin_config_dir}
> +          cd ${cfg.admin_config_dir}
> +
> +          ${pkgs.coreutils}/bin/cp ${config-json} config.json

Ah ok, first I didn’t use it but then I found modules using it. And symlinks definitely make sense.
