From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Sat, 04 Aug 2018 08:08:44 +0000
Message-ID: <44343.rc207702882@nixpkgs.nixlore.dev>
In-Reply-To: <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r207702882
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -98,28 +96,24 @@ common = rec { # attributes common to both builds
> [...]
> -  # prevent cycle; it needs to reference $dev
> -  postInstall = common.postInstall + ''
> -    moveToOutput bin/mysql_config "$dev"
> -    moveToOutput bin/mariadb_config "$dev"
> +  postInstall = ''
> +    rm -r "$out"/share/mysql
> +    rm -r "$out"/share/doc/mysql/{policy,systemd}
> +    rm "$out"/bin/{galera_new_cluster,galera_recovery,mariadb-service-convert,msql2mysql,my_print_defaults,mysql_convert_table_format,mysqld_safe_helper,mysql_install_db,mysql_plugin,mysql_secure_installation,mysql_setpermission,mysql_upgrade,mytop,perror,replace,resolveip,resolve_stack_dump,wsrep_sst_rsync_wan,mysql_config,mariadb_config}

Can you wrap or split long lines for readability?
