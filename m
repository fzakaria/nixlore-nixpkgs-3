From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Sun, 16 Jul 2017 21:11:42 +0000
Message-ID: <27433.rc127616875@nixpkgs.nixlore.dev>
In-Reply-To: <27433.rc127616220@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.rc127616220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127616875
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -153,35 +182,43 @@ let
>    wgCommand = "${pkgs.wireguard}/bin/wg";
>  
>    generateUnit = name: values:
> +    assert (values.privateKey != null || values.privateKeyFile != null);

Erm, right.

You should error out if both privateKey and privateKeyFile are set, or if both presharedKey and presharedKeyFile are set.
