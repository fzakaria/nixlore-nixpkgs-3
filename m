From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mailman: Give mailman a posix group
Date: Mon, 02 Mar 2020 02:28:26 +0000
Message-ID: <81468.rc386172934@nixpkgs.nixlore.dev>
In-Reply-To: <81468.patch.8a6c32abf570@nixpkgs.nixlore.dev>
References: <81468@nixpkgs.nixlore.dev> <81468.patch.8a6c32abf570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81468#discussion_r386172934
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -241,8 +246,8 @@ in {
>          mailmanCfg=$mailmanDir/mailman-hyperkitty.cfg
>          mailmanWebCfg=$mailmanWebDir/settings_local.json
>  
> -        install -m 0700 -o mailman -g nogroup -d $mailmanDir
> -        install -m 0700 -o ${cfg.webUser} -g nogroup -d $mailmanWebDir
> +        install -m 0700 -o mailman -g mailman -d $mailmanDir
> +        install -m 0700 -o ${cfg.webUser} -g mailman -d $mailmanWebDir

I don’t understand the purpose of this change. The directories are not group-readable.
