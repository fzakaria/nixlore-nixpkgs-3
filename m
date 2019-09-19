From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Thu, 19 Sep 2019 09:41:23 +0000
Message-ID: <65109.rc326082475@nixpkgs.nixlore.dev>
In-Reply-To: <65109.rc324457719@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev> <65109.rc324457719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#discussion_r326082475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      mail.pgp-key-id = mkDefault null;
> +
> +      # base64-encoded Ed25519 key for signing webhook payloads. This should be
> +      # consistent for all *.sr.ht sites, as we'll use this key to verify signatures
> +      # from other sites in your network.
> +      #
> +      # Use the srht-webhook-keygen command to generate a key.
> +      webhooks.private-key = mkDefault null;

This really is a sourcehut bug. Secrets dont go in config files.
