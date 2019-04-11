From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 11 Apr 2019 10:41:54 +0000
Message-ID: <59211.rc274362888@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc273596071@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc273596071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r274362888
X-GitHub-Login: Vskilet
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

And what if I use `runCommand` to generate it on build and store config and registration file in the nix store ? Is this a good idea ? There is some guidelines on this tricks ?
