From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Must-Staple and extra flags
Date: Sat, 29 Feb 2020 12:17:29 +0000
Message-ID: <80900.rc386024404@nixpkgs.nixlore.dev>
In-Reply-To: <80900.patch.ffb7b984b2c5@nixpkgs.nixlore.dev>
References: <80900@nixpkgs.nixlore.dev> <80900.patch.ffb7b984b2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80900#discussion_r386024404
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -136,6 +136,25 @@ let
> [...]
> +          Turns on the OCSP Must-Staple TLS extension.
> +          Make sure you know what you're doing! See:
> +          https://blog.apnic.net/2019/01/15/is-the-web-ready-for-ocsp-must-staple/
> +          https://blog.hboeck.de/archives/886-The-Problem-with-OCSP-Stapling-and-Must-Staple-and-why-Certificate-Revocation-is-still-broken.html
> +        '';
> +      };
> +
> +      additionalLegoRenewFlags = mkOption {

I'd marginally prefer `extraLegoRenewFlags` because it's more normative given similar options in NixOS (think frequently specified [`extraConfig`](https://nixos.org/nixos/options.html#extraconfig), [`extraPackages`](https://nixos.org/nixos/options.html#extrapackages), [`extraFlags`](https://nixos.org/nixos/options.html#extraflags), [`extraParams`](https://nixos.org/nixos/options.html#extraparams) or even more specific ones like `boot.loader.grub.extraEntries` or `hardware.pulseaudio.extraModules`).
