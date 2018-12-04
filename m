From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 17:45:19 +0000
Message-ID: <51306.rc238768317@nixpkgs.nixlore.dev>
In-Reply-To: <51306.rc238550103@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.rc238550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238768317
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +      enable = mkEnableOption "CockroachDB Server";
> +
> +      listen = addressOption "intra-cluster communication" 26257;
> +
> +      http = addressOption "http-based Admin UI" 8080;
> +
> +      locality = mkOption {
> +        type = types.nullOr types.str;

These strings need to be topographically ordered (from "least specific" qualifier to "most specific" in terms of where they are located regionally), and it's *very* unclear to me what happens when you merge things from two different modules and how the ordering works out.

Besides, individual generic modules cannot possibly know the datacenter/system the database is deployed on, making locality information impossible to derive reliably, outside of your own deploy-specific logic. Anything implicitly setting the `locality` option except for the actual top-level `configuration.nix` declaration itself in a single place is doing something wrong, AFAICS.

Perhaps option merging isn't the correct way to assert this, though
