From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 22 May 2019 19:36:44 +0000
Message-ID: <50618.rc286652700@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r286652700
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,193 @@
> [...]
> +        '';
> +      };
> +      passwordHMAC = mkOption {
> +        type = with types; uniq (strMatching "[0-9a-f]+\\$[0-9a-f]{64}");
> +        example = "f7efda5c189b999524f151318c0c86$d5b51b3beffbc02b724e5d095828e0bc8b2456e9ac8757ae3211a5d9b16a22ae";
> +        description = ''
> +          Password HMAC-SHA-256 for JSON-RPC connections. Must be a string of the
> +          format <SALT-HEX>$<HMAC-HEX>.

You need to escape `<` and `>` because it's XML. Without this the manual fails to build
