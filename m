From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Tue, 09 Apr 2019 17:00:43 +0000
Message-ID: <59211.rc273596071@nixpkgs.nixlore.dev>
In-Reply-To: <59211.r224535837@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.r224535837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r273596071
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,48 @@
> [...]
> +        Whether to enable mautrix-whatsapp, a puppeting bridge between Matrix and WhatsApp.
> +
> +        See <link xlink:href="https://github.com/tulir/mautrix-whatsapp/wiki/Bridge-setup">here</link> for documentation.
> +     '';
> +    };
> +
> +    config = mkOption {
> +      type = types.lines;

expect an attrset and convert to json, cf. https://github.com/NixOS/rfcs/pull/42
