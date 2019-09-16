From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Mon, 16 Sep 2019 11:56:52 +0000
Message-ID: <65109.rc324633069@nixpkgs.nixlore.dev>
In-Reply-To: <65109.rc324457719@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev> <65109.rc324457719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#discussion_r324633069
X-GitHub-Login: eadwu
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

As far as I know, the only configuration file for sourcehut lies in `/etc/sr.ht/config.ini` since the relative `config.ini` is out of the question unless one starts overriding the derivation.

```
a = 1;
${builtins.readFile path_to_external_file}
```
Would have the file contents of path_to_external_file in the file in the store.
