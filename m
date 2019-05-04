From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 04 May 2019 23:32:51 +0000
Message-ID: <60788.rc280998473@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r280998473
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,333 @@
> [...]
> +      sidekiqPort = lib.mkOption {
> +        description = "TCP port used by the mastodon-sidekiq service";
> +        type = lib.types.int;
> +        default = 55002;
> +      };
> +
> +      dbUser = lib.mkOption {
> +        description = "Postgres login username";

Is it much work to add a `dbType` option and support mysql as well?
