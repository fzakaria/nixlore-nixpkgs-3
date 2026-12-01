From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Tue, 01 Dec 2026 12:58:41 +0000
Message-ID: <543514.rc4754439136@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.70c0c4de9152@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.70c0c4de9152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4754439136
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201125841.mUpXmN0rnpXrhOPGcnnsz_sfe6gx1x5c46vJA1qDz6w@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,343 @@
> [...]
> +              https_port = lib.mkOption {
> +                type = lib.types.nullOr lib.types.port;
> +                default = null;
> +                apply = v: if v != null then v else -1;
> +                description = "The https port to listen on, default `null`, set it to non `null` to enable https.";
> +              };
> +              cert_file = lib.mkOption {
> +                type = lib.types.nullOr lib.types.externalPath;

nit: unlike `key_file`, tls certs are public, so `lib.types.nullOr lib.types.path` also works here if users want to pass a nix-store-generated certs.
