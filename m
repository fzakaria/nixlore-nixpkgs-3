From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Sat, 11 Jan 2020 17:24:54 +0000
Message-ID: <77444.rc365532477@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.496dff35cb5b@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.496dff35cb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365532477
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -181,10 +183,27 @@ in {
> [...]
> -    };
> +    environment.etc."mailman.cfg".text = mailmanCfg;
> +
> +    environment.etc."mailman3/settings.py".text = ''
> +      import os
> +
> +      # Required by mailman_web.settings, but will be overridden
> +      # settings_local.json is loaded.

You might have accidentally a word
