From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Tue, 27 Feb 2018 21:22:21 +0000
Message-ID: <27958.rc171070428@nixpkgs.nixlore.dev>
In-Reply-To: <27958.rc170782177@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev> <27958.rc170782177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#discussion_r171070428
X-GitHub-Login: basvandijk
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

Thanks, that [should be a string indeed](https://github.com/strongswan/strongswan/blob/master/src/swanctl/swanctl.opt#L1047). I'll update it.
