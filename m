From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 21:20:16 +0000
Message-ID: <65397.rc309901668@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309776043@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309776043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309901668
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +            webLocation = "/sympa";
> +          };
> +        };
> +      '';
> +    };
> +
> +    database = {
> +      type = mkOption {

A big :+1: for using `services.mysql.ensureDatabases`, `services.mysql.ensureUsers`, `services.postgresql.ensureDatabases`, and `services.postgresql.ensureUsers`. I highly suggest adding a `database.createLocally` option which defaults to `true` so users don't have to do any additional steps to provision a database. A decent example can be seen here: https://github.com/NixOS/nixpkgs/blob/c4ce832eeb8084879fa5d761019192506b39e032/nixos/modules/services/monitoring/zabbix-server.nix#L205-L224

Please let me know if anything isn't clear from the example or you have any questions as I'm always happy to help (especially when it comes to utilizing `ensureDatabases` and `ensureUsers`.
