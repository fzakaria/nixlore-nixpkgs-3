From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Sun, 20 Dec 2026 17:22:35 +0000
Message-ID: <473285.rc4994122807@nixpkgs.nixlore.dev>
In-Reply-To: <473285.rc2816576912@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.rc2816576912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r4994122807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
> @@ -0,0 +1,188 @@
> [...]
> +      spring.datasource = {
> +        url = "jdbc:sqlite:${cfg.dataDir}/database/jelu.db";
> +        driver-class-name = "org.sqlite.JDBC";
> +        username = "jelu_user"; # Default from Jelu docs
> +        password = "mypass1234"; # Default from Jelu docs
> +      };
> +      spring.jpa.database-platform = "org.hibernate.community.dialect.SQLiteDialect";
> +    };

I think we should still resolve this.
