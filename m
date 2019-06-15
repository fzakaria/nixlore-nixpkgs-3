From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 00:35:40 +0000
Message-ID: <63130.rc294027484@nixpkgs.nixlore.dev>
In-Reply-To: <63130.patch.1a1c14dba8db@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.patch.1a1c14dba8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294027484
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/2.2.nix b/pkgs/servers/monitoring/zabbix/2.2.nix
> @@ -101,4 +101,31 @@ in
> [...]
> +      mkdir -p $out/share/zabbix/db/schema
> +      cp -prvd database/postgresql/schema.sql $out/share/zabbix/db/schema/postgresql.sql
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      inherit branch;
> +      description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
> +      homepage = https://www.zabbix.com/;

Please quote if you don't mind.
