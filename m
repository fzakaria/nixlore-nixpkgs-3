From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 01 Sep 2019 15:03:19 +0000
Message-ID: <60788.rc319763716@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319763716
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,339 @@
> [...]
> +      };
> +      redisPort = lib.mkOption {
> +        description = "Redis port";
> +        type = lib.types.port;
> +        default = 6379;
> +      };
> +      dbHost = lib.mkOption {
> +        description = "Postgres database host";

```suggestion
        description = ''
          Postgres database host address, or path to Postgres database socket directory (usually <filename>/run/postgres</filename>).
          '';
```
