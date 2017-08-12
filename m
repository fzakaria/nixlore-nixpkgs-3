From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Sat, 12 Aug 2017 10:27:11 +0000
Message-ID: <28189.rc132815257@nixpkgs.nixlore.dev>
In-Reply-To: <28189.patch.69a4836df5f5@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev> <28189.patch.69a4836df5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#discussion_r132815257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -123,18 +140,43 @@ in
> [...]
>            echo  > ${cfg.privateConfig} '[syncserver]'
>            echo >> ${cfg.privateConfig} "secret = $(head -c 20 /dev/urandom | sha1sum | tr -d ' -')"
> +          chown ${cfg.user}:${cfg.group} ${cfg.privateConfig}
> +        fi
> +      '' + optionalString (cfg.sqlUri == defaultSqlUri) ''
> +        if ! test -e $(dirname ${defaultDbLocation}); then
> +          umask u=rwx,g=,o=
> +          mkdir -p $(dirname ${defaultDbLocation})

you can use `mkdir -m 700` instead of `umask`
