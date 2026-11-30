From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857388@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.70c0c4de9152@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.70c0c4de9152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857388
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.kFs7gj0lv8JySWLUgstIidZUewNsasy4hW4ufw0Q8Q8@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +    services.openlist = {
> +      enable = lib.mkEnableOption "OpenList, a file list program";
> +
> +      stateDir = lib.mkOption {
> +        type = lib.types.str;
> +        default = "/var/lib/openlist";
> +        description = "OpenList stores data and config file in this directory. Corresponds to the `--data` CLI argument.";
> +      };

Use `lib.types.externalPath` here so a nix path literal can't accidentally point `stateDir` into `/nix/store`. Also, instead of restricting `stateDir` to `/var/lib/*` via an assertion, we can use `StateDirectory = "openlist"` for the default path and fall back to `systemd.tmpfiles.settings` + `ReadWritePaths` for custom paths.

```suggestion
      stateDir = lib.mkOption {
        type = lib.types.externalPath;
        default = "/var/lib/openlist";
        description = "OpenList stores data and config file in this directory. Corresponds to the `--data` CLI argument.";
      };
```
