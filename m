From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add basic module documentation and warn about current upgrading issues
Date: Thu, 29 Nov 2018 03:59:26 +0000
Message-ID: <51053.rc237346512@nixpkgs.nixlore.dev>
In-Reply-To: <51053.patch.216a95454042@nixpkgs.nixlore.dev>
References: <51053@nixpkgs.nixlore.dev> <51053.patch.216a95454042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51053#discussion_r237346512
X-GitHub-Login: iimog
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

```suggestion
      CREATE ROLE nextcloud WITH LOGIN;
```
The PASSWORD keyword without actually supplying a 'password' string seems to be an SQL error. At least that happened for me and it seems to be in accordance with [the documentation](https://www.postgresql.org/docs/9.6/sql-createrole.html). Simply removing PASSWORD as in [the example](https://github.com/NixOS/nixpkgs/pull/51053#discussion_r236223484) from @Ekleog worked. BTW thanks for the documentation it helped me a lot.
