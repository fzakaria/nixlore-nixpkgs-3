From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sun, 23 Feb 2020 13:03:26 +0000
Message-ID: <80856.rc383002334@nixpkgs.nixlore.dev>
In-Reply-To: <80856.patch.7b14bbd7342c@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev> <80856.patch.7b14bbd7342c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#discussion_r383002334
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -136,6 +136,23 @@ let
> [...]
>        };
> +
> +      mustStaple = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Turns on the OCSP Must-Staple TLS extension.
> +          Make sure you know what you're doing!

I think a statement such as this deserves a link with an explanation of the situation.
