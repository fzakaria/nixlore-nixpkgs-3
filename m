From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Tue, 27 Feb 2018 00:32:23 +0000
Message-ID: <27958.rc170782177@nixpkgs.nixlore.dev>
In-Reply-To: <27958.patch.85abad9e1c70@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev> <27958.patch.85abad9e1c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#discussion_r170782177
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
> @@ -0,0 +1,1167 @@
> [...]
> +      '';
> +    } ''
> +      IKE preshared secret section for a specific secret. Each IKE PSK is
> +      defined in a unique section having the <literal>ike</literal> prefix.
> +    '';
> +
> +    private = mkPrefixedAttrsOfParams {
> +      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''

Shouldn't this just be a string?
