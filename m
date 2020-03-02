From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mailman: Give mailman a posix group
Date: Mon, 02 Mar 2020 02:29:02 +0000
Message-ID: <81468.rc386173035@nixpkgs.nixlore.dev>
In-Reply-To: <81468.patch.8a6c32abf570@nixpkgs.nixlore.dev>
References: <81468@nixpkgs.nixlore.dev> <81468.patch.8a6c32abf570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81468#discussion_r386173035
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -253,14 +258,14 @@ in {
>                  --arg archiver_key "$hyperkittyApiKey" \
>                  --arg secret_key "$secretKey" \
>                  >"$mailmanWebCfgTmp"
> -            chown ${cfg.webUser} "$mailmanWebCfgTmp"
> +            chown ${cfg.webUser}:mailman "$mailmanWebCfgTmp"

The config contains secrets. What reason would there be for another service to want to read this file?
