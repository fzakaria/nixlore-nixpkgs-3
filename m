From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 10 Apr 2019 23:10:40 +0000
Message-ID: <59211.rc274200776@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc273596071@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc273596071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r274200776
X-GitHub-Login: Ma27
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

I have to admit that until now I've simply included some config files in a `mautrix-whatsapp.service`. I guess that there's no standardized approach to include/merge multiple yaml files.

Unfortunately I can't think of a better solution right now, so I guess that the best approach is to request such a feature at upstream (and probably create a patch for this).
