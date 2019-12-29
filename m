From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 29 Dec 2019 21:19:51 +0000
Message-ID: <60788.rc361872936@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r361872936
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,475 @@
> [...]
> +
> +        cat > /var/lib/mastodon/.secrets_env <<EOF
> +        SECRET_KEY_BASE=$(cat ${cfg.secretKeyBaseFile})
> +        OTP_SECRET=$(cat ${cfg.otpSecretFile})
> +        VAPID_PRIVATE_KEY=$(cat ${cfg.vapidPrivateKeyFile})
> +        VAPID_PUBLIC_KEY=$(cat ${cfg.vapidPublicKeyFile})
> +        DB_PASS=$(cat ${cfg.database.passwordFile})
> +        SMTP_PASSWORD=$(cat ${cfg.smtp.passwordFile})

To support passwords with spaces:
```
        DB_PASS="$(cat ${cfg.database.passwordFile})"
        SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"

```
