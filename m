From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Fri, 14 Feb 2020 08:36:57 +0000
Message-ID: <60339.rc379305436@nixpkgs.nixlore.dev>
In-Reply-To: <60339.rc363966467@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev> <60339.rc363966467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#discussion_r379305436
X-GitHub-Login: thoferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -150,8 +150,16 @@ let
> [...]
> +        type = with types; nullOr str;
> +        default = null;
> +        description = "The base64 public key of the peer.";
> +      };
> +
> +      publicKeyFile = mkOption {
> +        example = "/var/lib/wireguard/pubkey";
> +        type = with types; nullOr str;

Rebased and fixed.
