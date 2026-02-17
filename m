From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Tue, 17 Feb 2026 11:35:37 +0000
Message-ID: <473285.rc2816576912@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2816576912
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260217113537.MNiIC85KorblXFEDoSRVpPJMUM6yw6W7m1AF6O6n6ow@z>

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

How about we instead define these as submodule options?  This would also allow them to have better priority.
