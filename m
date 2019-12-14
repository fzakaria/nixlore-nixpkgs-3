From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 14 Dec 2019 21:24:45 +0000
Message-ID: <60788.rc357939375@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc346662522@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc346662522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r357939375
X-GitHub-Login: ghost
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

Should be fixed, please confirm
