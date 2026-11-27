From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 15:32:13 +0000
Message-ID: <574920.rc4721199101@nixpkgs.nixlore.dev>
In-Reply-To: <574920.rc4721118633@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.rc4721118633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4721199101
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127153213.dAJ9i_HXty1GHCtEC0E5PkryXuHd463_A7MXlga038A@z>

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

If they don't have to be writeable I'd propose this:

```diff
modified   nixos/modules/services/web-apps/bulwark.nix
@@ -885,12 +885,11 @@ in
           ${pkgs.coreutils}/bin/mkdir ${cfg.admin_config_dir}
           cd ${cfg.admin_config_dir}
 
-          ${pkgs.coreutils}/bin/cp ${config-json} config.json
-          ${pkgs.coreutils}/bin/cp ${policy-json} policy.json
-          ${pkgs.coreutils}/bin/cp -r ${plugins} plugins
-          ${pkgs.coreutils}/bin/chmod u+w plugins
-          ${pkgs.coreutils}/bin/cp -r ${plugin-config} plugin-config
-          ${pkgs.coreutils}/bin/cp -r ${themes} themes
+          ln -sf ${config-json} config.json
+          ln -sf ${policy-json} policy.json
+          ln -sf ${plugin-config} plugin-config
+          ln -sf ${themes} themes
+          ${pkgs.coreutils}/bin/cp --no-preserve=mode -r ${plugins} plugins
           ${if (cfg.admin != null) then "${pkgs.coreutils}/bin/cp ${admin-json} admin.json" else ""}
 
           # Create plugin signatures
```

That works across service restarts.
