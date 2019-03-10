From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sun, 10 Mar 2019 04:15:37 +0000
Message-ID: <56719.rc264022945@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc262238604@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc262238604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264022945
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +      environment = {
> +        LISTEN_ADDR = "${cfg.listenAddress}:${toString cfg.listenPort}";
> +        DATABASE_URL = "postgresql://${dbUser}:${dbPassword}@${dbHost}/${dbName}?sslmode=disable";
> +        RUN_MIGRATIONS = "1";
> +        CREATE_ADMIN = "1";
> +        ADMIN_USERNAME = "${cfg.adminUser}";
> +        ADMIN_PASSWORD = "${cfg.adminPassword}";

Awesome!
