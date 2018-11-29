From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Thu, 29 Nov 2018 10:59:12 +0000
Message-ID: <51053.rc237439674@nixpkgs.nixlore.dev>
In-Reply-To: <51053.rc237346512@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.rc237346512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r237439674
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -0,0 +1,99 @@
> [...]
> +      <link linkend="opt-services.nextcloud.config.adminuser">adminuser</link> = "root";
> +    };
> +  };
> +
> +  services.postgresql = {
> +    <link linkend="opt-services.postgresql.enable">enable</link> = true;
> +    <link linkend="opt-services.postgresql.initialScript">initialScript</link> = pkgs.writeText "psql-init" ''
> +      CREATE ROLE nextcloud WITH LOGIN PASSWORD;

good catch ! I tested this ina VM declaration, but forgot to change this here as well:)
