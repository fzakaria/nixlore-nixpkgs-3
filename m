From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Mon, 24 Aug 2020 14:06:51 +0000
Message-ID: <49413.rc475638638@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc475248270@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc475248270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475638638
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,335 @@
> [...]
> +      #   name = username;
> +      #   ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
> +      # } ];
> +    };
> +
> +    services.epgstation.settings = let
> +      defaultSettings = {
> +        inherit (cfg) readOnlyOnce serverPort mirakurunPath encode;

I reorganized the options and migrated some of them to freeform modules. I kept some of the options unchanged for 1. settings with wide effects on the system (e.g., ports, database creation), 2. settings that are prevalent in other modules (e.g., ports), 3. settings that shouldn't appear at all in the resulting configuration file under some condition (e.g., basicAuth). Such settings doesn't have `mkDefault` applied to catch conflicting settings.

I also un-exposed some database options which most users don't need to change.
