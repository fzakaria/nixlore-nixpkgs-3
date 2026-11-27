From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 15:23:36 +0000
Message-ID: <574920.rc4721118633@nixpkgs.nixlore.dev>
In-Reply-To: <574920.patch.77b863a17eb4@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.patch.77b863a17eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4721118633
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127152336.4Z7KqJNTRKcG-QqX-g-rZaHrdX4C2pcDZbEQrQs0RgY@z>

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

Do all these files have to be mutable? I see that the plugins must be in a writeable directory for the signatures to be generated but the other files could probably be R/O and just symlinks into the store?
