From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: Fix sieve scripts
Date: Sat, 14 Jan 2017 09:25:29 +0000
Message-ID: <21864.rc96112439@nixpkgs.nixlore.dev>
In-Reply-To: <21864.patch.75aaae34a973@nixpkgs.nixlore.dev>
References: <21864@nixpkgs.nixlore.dev> <21864.patch.75aaae34a973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21864#discussion_r96112439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -241,18 +241,21 @@ in
> [...]
>          rm -rf ${stateDir}/sieve
>        '' + optionalString (cfg.sieveScripts != {}) ''
>          mkdir -p ${stateDir}/sieve
>          ${concatStringsSep "\n" (mapAttrsToList (to: from: ''
>            if [ -d '${from}' ]; then
>              mkdir '${stateDir}/sieve/${to}'
> -            cp "${from}/"*.sieve '${stateDir}/sieve/${to}'
> +            cp -p "${from}/"*.sieve '${stateDir}/sieve/${to}'

By newer you mean the same timestamp as their source files?
