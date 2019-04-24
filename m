From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 24 Apr 2019 23:07:16 +0000
Message-ID: <59211.rc278350501@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc278110561@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc278110561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r278350501
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,96 @@
> [...]
> +    configOptions = mkOption {
> +      type = types.attrs;
> +      description = ''
> +        This options will be transform in YAML configuration file for the bridge
> +
> +        Look <link xlink:href="https://github.com/tulir/mautrix-whatsapp/wiki/Bridge-setup">here</link> for documentation.
> +      '';
> +      example = ''

True, but there are two reasons why I still think that it's better to keep this as example:

* Some mandatory values like HS tokens need to be set manually. For instance when I see a `default` value that appears reasonable to me I don't try to tweak it at first and then people might be confused when it breaks at runtime.
* It's harder to unset options than to declare new ones. For instance when using `postgres` instead of `sqlite` for persistence, you'd have to unset `uri` using `mkForce`.
