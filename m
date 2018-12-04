From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 18:19:08 +0000
Message-ID: <51306.rc238780091@nixpkgs.nixlore.dev>
In-Reply-To: <51306.rc238550103@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.rc238550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238780091
X-GitHub-Login: aszlig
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

> and it's very unclear to me what happens when you merge things from two different modules and how the ordering works out.

This is controlled via [mkBefore/mkAfter/mkOrder](https://nixos.org/nixos/manual/#sec-modularity) based on a priority value, so if you want to append a locality you'd just do `locality = mkAfter "foobar"`.

But okay, if you want to prevent that from being possible (except via overrides), then it makes sense to leave it at `str`.

> Besides, individual generic modules cannot possibly know the datacenter/system the database is deployed on

Maybe generic modules might not know, but let's say you have a module that defines these values by discovery of other nodes, eg. [this](https://github.com/headcounter/deployment/blob/c74d9b63a4aa7c0c91b6f0aca1c72b6db3e91b1b/hydra.nix#L84-L93) comes into my mind, where the build slaves for Hydra are discovered using the nodes attribute.
