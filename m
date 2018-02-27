From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Tue, 27 Feb 2018 23:55:14 +0000
Message-ID: <27958.rc171106168@nixpkgs.nixlore.dev>
In-Reply-To: <27958.patch.85abad9e1c70@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev> <27958.patch.85abad9e1c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#discussion_r171106168
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
> @@ -0,0 +1,1167 @@
> [...]
> +      '';
> +    } ''
> +      Private key decryption passphrase for a key in the <literal>rsa</literal>
> +      folder.
> +    '';
> +
> +    ecdsa = mkPrefixedAttrsOfParams {
> +      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''

I believe this and the other `file` options surrounding also should be plain strings.
