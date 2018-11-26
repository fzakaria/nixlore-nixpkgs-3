From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Mon, 26 Nov 2018 09:38:34 +0000
Message-ID: <51053.rc236179008@nixpkgs.nixlore.dev>
In-Reply-To: <51053.patch.216a95454042@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.patch.216a95454042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236179008
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -0,0 +1,91 @@
> [...]
> +    <literal><link xlink:href="http://php.net/manual/en/reserved.variables.server.php">$_SERVER['HTTP_HOST']</link></literal>)
> +    those can be added using
> +    <literal><link linkend="opt-services.nextcloud.config.extraTrustedDomains">services.nextcloud.config.extraTrustedDomains</link></literal>.
> +  </para>
> + </section>
> +
> + <section xml:id="module-services-nextcloud-pitfalls-during-upgrade">
> +  <title>Pitfalls during upgrade</title>

Nit: it's not “during upgrade” if it's at a configuration change. This could lead users to disregard the content of this section when they're fiddling with their parameters at the first configuration.

Maybe just “Pitfalls” would be better?
