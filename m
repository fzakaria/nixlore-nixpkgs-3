From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sun, 03 Feb 2019 01:27:43 +0000
Message-ID: <45412.rc253284090@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r253284090
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -57,17 +175,60 @@ in
> [...]
> +
> +      preStart = ''
> +        ln -sf ${eulaFile} eula.txt
> +      '' + (if cfg.declarative then ''
> +
> +        if [ -e .declarative ]; then
> +
> +          # Was declarative before, no need to back up anything

The reason we need this is because if we just backup every time when starting, we'd overwrite the previous backup (which could have been the original stateful config we *don't* want to override). An alternative is to just keep on backing up everything, but that's pointless because the declarative ones we don't want to keep.

So instead we detect whether the state is in declarative or stateful mode, and back up only when it's stateful.
