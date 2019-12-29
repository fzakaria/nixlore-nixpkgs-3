From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 29 Dec 2019 21:43:04 +0000
Message-ID: <60788.rc361873953@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc346662522@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc346662522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r361873953
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,467 @@
> [...]
> +          mkdir -p $(dirname ${cfg.otpSecretFile})
> +          bin/rake secret > ${cfg.otpSecretFile}
> +        fi
> +        if ! test -f ${cfg.vapidPrivateKeyFile}; then
> +          mkdir -p $(dirname ${cfg.vapidPrivateKeyFile}) $(dirname ${cfg.vapidPublicKeyFile})
> +          keypair=$(bin/rake webpush:generate_keys)
> +          echo $keypair | grep Private | sed 's/^Private -> //' > ${cfg.vapidPrivateKeyFile}
> +          echo $keypair | grep Public | sed 's/^Public  -> //' > ${cfg.vapidPublicKeyFile}

Yes, it's fixed.
