From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Sat, 12 Aug 2017 17:58:25 +0000
Message-ID: <28189.rc132823125@nixpkgs.nixlore.dev>
In-Reply-To: <28189.patch.69a4836df5f5@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev> <28189.patch.69a4836df5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#discussion_r132823125
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -126,16 +143,45 @@ in
> [...]
> +        PermissionsStartOnly = true;
> +      };
> +
>        preStart = ''
>          if ! test -e ${cfg.privateConfig}; then
> -          umask u=rwx,g=x,o=x
> -          mkdir -p $(dirname ${cfg.privateConfig})
> +          mkdir -m 700 -p $(dirname ${cfg.privateConfig})

The directory will be not readable by the `syncserver` user as it is owned by root.
