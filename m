From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turtl-server: init at 2018-11-05
Date: Fri, 16 Nov 2018 22:06:36 +0000
Message-ID: <50409.rc234362079@nixpkgs.nixlore.dev>
In-Reply-To: <50409.patch.bb414f38fdb2@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev> <50409.patch.bb414f38fdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409#discussion_r234362079
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/turtl-server.nix b/nixos/modules/services/web-apps/turtl-server.nix
> @@ -0,0 +1,385 @@
> [...]
> +      plugins:
> +        plugin_location: ${cfg.plugin.location}
> +        analytics:
> +          enabled: ${toString cfg.plugin.analytics}
> +        email:
> +          enabled: ${toString cfg.plugin.email}
> +        sync:
> +          enabled: ${toString cfg.plugin.sync}

This will result in `sync: enabled: 1`, is that right? You can use `lib.boolToString` to get the strings `"false"` or `"true"`
