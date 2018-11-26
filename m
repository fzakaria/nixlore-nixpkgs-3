From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Mon, 26 Nov 2018 09:36:05 +0000
Message-ID: <51053.rc236178175@nixpkgs.nixlore.dev>
In-Reply-To: <51053.patch.216a95454042@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.patch.216a95454042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236178175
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

Instead of advertising a user/password authentication, I think we should advertise the unix-authentication version of the configuration in the example, where the nextcloud user is authenticated by unix socket, as it in particular avoids having a “secret” in plaintext in the store.
