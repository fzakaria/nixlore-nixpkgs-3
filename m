From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 02:24:08 +0000
Message-ID: <38586.rc179975133@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179967582@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179967582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179975133
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,196 @@
> [...]
> +          For strict, set to GETDNS_AUTHENTICATION_REQUIRED. 
> +          for opportunistic, use GETDNS_AUTHENTICATION_NONE.
> +        '';
> +      };
> +
> +      queryPaddingBlocksize = mkOption {
> +        default = "128";
> +        type = types.str;

this results in a coercion error, because these values are interpolated into the configuration file string. Does it make more sense to coerce them beforehand in the `let` expression, or should we just declare them as `types.str`?
