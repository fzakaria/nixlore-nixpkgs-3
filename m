From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Tue, 27 Nov 2018 22:44:29 +0000
Message-ID: <51053.rc236877439@nixpkgs.nixlore.dev>
In-Reply-To: <51053.rc236178175@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.rc236178175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236877439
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

Thanks! And yes, unfortunately this appears to be a limitation of the `postgresql` module, that doesn't allow for declaratively defining databases and users. For an example of nix handling user content there's `services.openldap.declarativeContents`, but here we'd want something lighter, like `services.mysql.ensureDatabases` / `services.mysql.ensureUsers`.

Anyway, this is quite unrelated to this PR now :)
