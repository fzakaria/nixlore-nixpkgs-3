From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Mon, 23 Mar 2020 21:32:19 +0000
Message-ID: <78810.rc396769645@nixpkgs.nixlore.dev>
In-Reply-To: <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r396769645
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,541 @@
> [...]
> +          echo $keypair | grep --only-matching "Public -> [^ ]\+" | sed 's/^Public -> //' > ${cfg.vapidPublicKeyFile}
> +        fi
> +
> +        cat > /var/lib/mastodon/.secrets_env <<EOF
> +        SECRET_KEY_BASE=$(cat ${cfg.secretKeyBaseFile})
> +        OTP_SECRET=$(cat ${cfg.otpSecretFile})
> +        VAPID_PRIVATE_KEY=$(cat ${cfg.vapidPrivateKeyFile})
> +        VAPID_PUBLIC_KEY=$(cat ${cfg.vapidPublicKeyFile})

Every variable here must be enclosed in double quotes as it is done with `DB_PASS`. I had one of my base64 encoded secrets end in a `=` and that messed up my environment.
