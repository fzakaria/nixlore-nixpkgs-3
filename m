From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Mon, 17 Jul 2017 14:02:21 +0000
Message-ID: <27433.rc127715851@nixpkgs.nixlore.dev>
In-Reply-To: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127715851
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -91,7 +106,22 @@ let
> [...]
> +          want to store the key in the world-readable Nix store.
> +        '';
> +      };
> +
> +      presharedKeyFile = mkOption {
> +        default = null;
> +        example = "/private/wireguard_psk";
> +        type = with types; nullOr str;

`nullOr path` feels more appropriate.
