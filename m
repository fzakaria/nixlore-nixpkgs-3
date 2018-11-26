From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Mon, 26 Nov 2018 11:50:57 +0000
Message-ID: <51053.rc236223484@nixpkgs.nixlore.dev>
In-Reply-To: <51053.rc236178175@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.rc236178175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236223484
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -0,0 +1,91 @@
> [...]
> +{
> +  services.nextcloud = {
> +    <link linkend="opt-services.nextcloud.enable">enable</link> = true;
> +    <link linkend="opt-services.nextcloud.hostName">hostName</link> = "nextcloud.tld";
> +    <link linkend="opt-services.nextcloud.nginx.enable">nginx.enable</link> = true;
> +    config = {
> +      <link linkend="opt-services.nextcloud.config.dbtype">dbtype</link> = "pgsql";
> +      <link linkend="opt-services.nextcloud.config.dbpass">dbpass</link> = "certainly-very-secret";

BTW, forgot to write down the unix-authentication version of the configuration: mine looks like this (including only the bits that diverge from the code you wrote):
```nix
{
  # ...
  services.nextcloud.config = {
    dbtype = "pgsql";
    dbname = "nextcloud";
    dbuser = "nextcloud";
    dbhost = "/tmp"; # nextcloud will add /.s.PGSQL.5432 by itself
    adminuser = "root";
    adminpassFile = "/root/nextcloud.adminpass";
  };
  services.postgresql.initialScript = pkgs.writeText "psql-init" ''
    CREATE ROLE nextcloud WITH LOGIN;
    CREATE DATABASE nextcloud WITH OWNER nextcloud;
  '';
}
```
