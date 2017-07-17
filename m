From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Mon, 17 Jul 2017 11:56:38 +0000
Message-ID: <27433.rc127688547@nixpkgs.nixlore.dev>
In-Reply-To: <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.patch.a93e3a98dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127688547
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -134,14 +164,17 @@ let
> [...]
>  
> -    ${concatStringsSep "\n\n" (map (peer: ''
> +    ${concatStringsSep "\n\n" (map (peer:
> +    assert (peer.presharedKeyFile != null) != (peer.presharedKey != null);
> +    ''
>      [Peer]
>      PublicKey = ${peer.publicKey}
> +    ${optionalString (peer.presharedKeyFile != null) "PresharedKey = $(cat ${peer.presharedKeyFile})"}

For PrivateKey, you do `PrivateKey = ${if values.privateKeyFile != null then "$(cat ${values.privateKeyFile})" else values.privateKey}`, which is nice since it's clear and one line. However, for PresharedKey, you do two lines.

Can you decide on one strategy so that this is consistent?

(Also, since you're in bash, you can do `$(< path/to/file)` to avoid execing cat.)
