From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wireguard: allow not storing private keys in world-readable /nix/store
Date: Mon, 17 Jul 2017 14:08:25 +0000
Message-ID: <27433.rc127717577@nixpkgs.nixlore.dev>
In-Reply-To: <27433.rc127688547@nixpkgs.nixlore.dev>
References: <27433@nixpkgs.nixlore.dev> <27433.rc127688547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27433#discussion_r127717577
X-GitHub-Login: ericsagnes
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

Note that there is a nix function to get a file contents, `lib.strings.fileContents`.
