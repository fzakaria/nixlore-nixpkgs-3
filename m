From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mailman: Give mailman a posix group
Date: Mon, 02 Mar 2020 05:01:56 +0000
Message-ID: <81468.rc386198389@nixpkgs.nixlore.dev>
In-Reply-To: <81468.rc386172934@nixpkgs.nixlore.dev>
References: <81468@nixpkgs.nixlore.dev> <81468.rc386172934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81468#discussion_r386198389
X-GitHub-Login: benley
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

Also for what it's worth this isn't the _only_ way to do this.  Another workaround would be to set mod 0711 on the directories, and make some subparts of them world-readable, but using membership in a shared group seems slightly cleaner to me.
