From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: remove deprecated extraSubservices option
Date: Sun, 20 Oct 2019 17:37:38 +0000
Message-ID: <71067.rc336788432@nixpkgs.nixlore.dev>
In-Reply-To: <71067.rc336787612@nixpkgs.nixlore.dev>
References: <71067@nixpkgs.nixlore.dev> <71067.rc336787612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71067#discussion_r336788432
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -233,6 +233,7 @@ with lib;
>      (mkRemovedOptionModule [ "services" "mysql" "rootPassword" ] "Use socket authentication or set the password outside of the nix store.")
>      (mkRemovedOptionModule [ "services" "zabbixServer" "dbPassword" ] "Use services.zabbixServer.database.passwordFile instead.")
>      (mkRemovedOptionModule [ "systemd" "generator-packages" ] "Use systemd.packages instead.")
> +    (mkRemovedOptionModule [ "services" "httpd" "extraSubservices" ] "Most existing subservices have been ported to the NixOS module system. Please update your configuration accordingly.")

I didn't know about that PR. Thank you, I'll update accordingly.
