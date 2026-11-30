From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857394@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857394
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.lPJSB14001CEfsZaUXBUhctH0uXfeqpoJLt-jEcDq54@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +        description = "OpenList user name. If not set, a user named `openlist` will be created.";
> +      };
> +
> +      group = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = "OpenList group name. If not set, a group named `openlist` will be created.";
> +      };

Prefer `type = lib.types.str; default = "openlist";` (and create `users.users.openlist` / `users.groups.openlist` when `cfg.user == "openlist"` / `cfg.group == "openlist"`). With `default = null`, downstream configs referencing `config.services.openlist.user` get `null`.

```suggestion
      user = lib.mkOption {
        type = lib.types.str;
        default = "openlist";
        description = "User account under which OpenList runs.";
      };

      group = lib.mkOption {
        type = lib.types.str;
        default = "openlist";
        description = "Group under which OpenList runs.";
      };
```
