From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Tue, 27 Nov 2018 21:35:18 +0000
Message-ID: <51053.rc236855699@nixpkgs.nixlore.dev>
In-Reply-To: <51053.rc236178175@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.rc236178175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236855699
X-GitHub-Login: Ma27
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

btw I updated the documentation, in fact you're right, we shouldn't promote user/password auth :)

I kept the `initialScript` example, it's IMHO the easiest way for a setup, in case of an existing database you'd have to do this manually right? In the end Nix doesn't work for user data, so there's actually no way around,right?
