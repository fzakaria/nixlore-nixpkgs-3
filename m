From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 16 Jan 2022 21:16:50 +0000
Message-ID: <59211.rc785495604@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r785495604
X-GitHub-Login: zopieux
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

Recent NixOS seems to require `isSystemUser` or `isNormalUser` here, as well as a group.
