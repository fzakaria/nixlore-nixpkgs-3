From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Thu, 29 Nov 2018 13:52:21 +0000
Message-ID: <51053.rc237493521@nixpkgs.nixlore.dev>
In-Reply-To: <51053.patch.216a95454042@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.patch.216a95454042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r237493521
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -0,0 +1,99 @@
> [...]
> +  services.nextcloud = {
> +    <link linkend="opt-services.nextcloud.enable">enable</link> = true;
> +    <link linkend="opt-services.nextcloud.hostName">hostName</link> = "nextcloud.tld";
> +    <link linkend="opt-services.nextcloud.nginx.enable">nginx.enable</link> = true;
> +    config = {
> +      <link linkend="opt-services.nextcloud.config.dbtype">dbtype</link> = "pgsql";
> +      <link linkend="opt-services.nextcloud.config.dbuser">dbuser</link> = "nextcloud";
> +      <link linkend="opt-services.nextcloud.config.dbhost">dbhost</link> = "/tmp"; # nextcloud will add /.s.PGSQL.5432 by itself

Should this not rather be localhost?
