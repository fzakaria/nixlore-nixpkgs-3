From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 02:48:46 +0000
Message-ID: <50891.rc447376113@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447376113
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +            default = "/run/tinydns-${name}";
> +            description = ''
> +              Set this to an on-disk location to permanently store the DNS record database.
> +            '';
> +          };
> +
> +          secondaries = mkOption {
> +            type = with types; attrsOf (submodule (

Again, see my previous comment. This even isn't necessary, since the scope of the previous `with types;` is overlapping with this occasion.
