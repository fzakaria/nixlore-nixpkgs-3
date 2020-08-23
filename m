From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:30:02 +0000
Message-ID: <49413.rc475196149@nixpkgs.nixlore.dev>
In-Reply-To: <49413.r472995375@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.r472995375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475196149
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,318 @@
> [...]
> +
> +    services.mirakurun.enable = mkDefault true;
> +
> +    services.mysql = {
> +      enable = mkDefault true;
> +      package = mkDefault pkgs.mysql;
> +      ensureDatabases = [ cfg.database.name ];
> +      # FIXME: mysqljs does not yet support auth_socket

Here `FIXME` may be appropriate, but should be rephrased to something actionable (`# FIXME: enable once mysqljs supports auth_socket`).
