From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Wed, 29 Apr 2020 14:29:51 +0000
Message-ID: <60339.rc417360568@nixpkgs.nixlore.dev>
In-Reply-To: <60339.rc417309780@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev> <60339.rc417309780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#discussion_r417360568
X-GitHub-Login: thoferon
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

That case would be caught by this assertion as well since `(null != null) != (null != null)` is false. I basically copied the pre-existing logic for `privateKey` and `privateKeyFile`.
