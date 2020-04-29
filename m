From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Wed, 29 Apr 2020 13:23:34 +0000
Message-ID: <60339.rc417309780@nixpkgs.nixlore.dev>
In-Reply-To: <60339.patch.678854f271ae@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev> <60339.patch.678854f271ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#discussion_r417309780
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -420,20 +430,36 @@ in
> [...]
> +            }
> +          ];
> +          peerAssertions = builtins.concatLists (map (peer:
> +            let
> +              peerName = if peer.publicKey != null then peer.publicKey else peer.publicKeyFile;
> +            in
> +            [
> +              {

I think we need an assert that one of: publicKey or publicKeyFile is set? I don't see one, but it is possible.
