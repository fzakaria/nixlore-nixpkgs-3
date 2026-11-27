From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 15:46:16 +0000
Message-ID: <574920.rc4721325544@nixpkgs.nixlore.dev>
In-Reply-To: <574920.rc4721118633@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.rc4721118633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4721325544
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127154616.33dvdZj3dAp-RZIshEl9kdJnPsQ-7GUIkoKW8ARKXls@z>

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

I appreciate you trying to do the right thing with `pkgs.coreutils` everwhere but you should either construct `PATH` with a list of packages through one of the helper functions in nixpkgs or in this case not bother because all stage2 services have coreutils, findutils, grep, sed, systemd, … on their path (see relevant recent change: https://github.com/NixOS/nixpkgs/commit/b8a8774af048bb10ac6eee923ee0a951aec061fc).
