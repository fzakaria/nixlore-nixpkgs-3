From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Sun, 22 Sep 2019 15:28:31 +0000
Message-ID: <60339.rc326906659@nixpkgs.nixlore.dev>
In-Reply-To: <60339.rc316199154@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev> <60339.rc316199154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#discussion_r326906659
X-GitHub-Login: thoferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -124,8 +124,16 @@ let
> [...]
> -        description = "The base64 public key the peer.";
> +        type = with types; nullOr str;
> +        default = null;
> +        description = "The base64 public key of the peer.";
> +      };
> +
> +      publicKeyFile = mkOption {
> +        example = "/var/wireguard/pubkey";

I changed this.
