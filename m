From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 24 Apr 2019 13:46:58 +0000
Message-ID: <59211.rc278133377@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc278110561@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc278110561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r278133377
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

I'd say we keep place this into an example because defaults usually indicate that it's a sensitive value that works out of the box IMHO, but you have to tweak the config to get it working.
Also you use an attribute set as example, then you'll have syntax highlighting for free in the manual :)
