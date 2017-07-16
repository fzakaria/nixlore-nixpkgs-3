From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Sun, 16 Jul 2017 21:16:29 +0000
Message-ID: <27433.rc127616982@nixpkgs.nixlore.dev>
In-Reply-To: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127616982
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -182,7 +186,8 @@ let
>    wgCommand = "${pkgs.wireguard}/bin/wg";
>  
>    generateUnit = name: values:
> -    assert (values.privateKey != null || values.privateKeyFile != null);
> +    # exactly one way to specify the private key must be set
> +    assert (values.privateKey != null) != (values.privateKeyFile != null);

This is good. But you need something similar for preshared keys: only one of the keys may be specified, but not both.
