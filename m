From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Mon, 04 Mar 2019 20:56:03 +0000
Message-ID: <56719.rc262238604@nixpkgs.nixlore.dev>
In-Reply-To: <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r262238604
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

Would you be open to modifying the code to not store plaintext passwords in the Nix store? Instead of this approach you could generate an [EnvironmentFile](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#EnvironmentFile=) in your preStart script which is only readable by your miniflux user and tell the service to use this generated file instead of storing your passwords in the environment variables defined in the world readable service file. The adminPassword option could be renamed to adminPasswordFile and the environment file could be populated with that so the user never has to enter a password value into the nix store.

EDIT: I now see that @Infinisil suggested in the previous PR to *not* use an EnvironmentFile, but I'll point out that when he suggested that the code did *not* contain the ADMIN_PASSWORD variable. Had the code contained a sensitive password at that point I imagine the suggestion would not have been made.
