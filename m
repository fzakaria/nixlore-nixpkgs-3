From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 23 Jan 2022 06:33:38 +0000
Message-ID: <59211.rc790233804@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc785495604@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc785495604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r790233804
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,131 @@
> [...]
> +        Group = "matrix-synapse";
> +        SupplementaryGroups = "matrix-synapse";
> +        UMask = 0027;
> +        Restart = "always";
> +      };
> +    };
> +
> +    users.users.mautrix-whatsapp = {};

Yes that why i would like to use `DynamicUser`
