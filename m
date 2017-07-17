From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Mon, 17 Jul 2017 14:01:16 +0000
Message-ID: <27433.rc127715560@nixpkgs.nixlore.dev>
In-Reply-To: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127715560
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -23,8 +23,23 @@ let
> [...]
> +          Warning: Consider using privateKeyFile instead if you do not
> +          want to store the key in the world-readable Nix store.
> +        '';
> +      };
> +
> +      privateKeyFile = mkOption {
> +        example = "/private/wireguard_key";
> +        type = with types; nullOr str;

`nullOr path` feels more appropriate.
