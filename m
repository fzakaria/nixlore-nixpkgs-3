From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 18:06:51 +0000
Message-ID: <49413.rc475248270@nixpkgs.nixlore.dev>
In-Reply-To: <49413.r473030754@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.r473030754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475248270
X-GitHub-Login: infinisil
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

Consider using the recently-introduced freeform modules: #82743 
They allow you to change the `settings` type to expose such options directly, like
```nix
{
  settings = mkOption {
    type = types.submodule {
      freeformType = settingsFmt.type;
      options.readOnlyOnce = mkOption { ... };
      options.serverPort = mkOption { ... };
      # ...
    };
  };
}
```

Then there's only one way to set these options through `cfg.settings.readOnlyOnce` (and not through both `cfg.readOnlyOnce` and `cfg.settings.readOnlyOnce`), while still having documentation in the manual for them

Can also do the same with all the mysql options that are mirrored under `cfg.database`
