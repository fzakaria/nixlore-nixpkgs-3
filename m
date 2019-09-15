From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Sun, 15 Sep 2019 11:17:04 +0000
Message-ID: <65109.rc324457719@nixpkgs.nixlore.dev>
In-Reply-To: <65109.patch.b015be302070@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev> <65109.patch.b015be302070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#discussion_r324457719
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

Serious security problem here.
Any idea? I thought of just appending this part from the content of a secure file, creating a third, non-store config for the service to use.
