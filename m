From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:54:26 +0000
Message-ID: <18590.rc82697901@nixpkgs.nixlore.dev>
In-Reply-To: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82697901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/huginn.nix b/nixos/modules/services/misc/huginn.nix
> @@ -0,0 +1,728 @@
> [...]
> +	mkdir -p ${cfg.statePath}/tmp/cache
> +        mkdir -p ${cfg.statePath}/tmp/sockets
> +
> +        touch ${cfg.statePath}/tmp/secrets
> +	if [ "${cfg.appSecretToken}" = "" ]; then
> +	  printf "APP_SECRET_TOKEN=" >>  ${cfg.statePath}/tmp/secrets
> +          tr -dc A-Za-z0-9 < /dev/urandom 2> /dev/null | head -c 32 >> ${cfg.statePath}/tmp/secrets
> +	  echo "" >> ${cfg.statePath}/tmp/secrets

```
printf 'APP_SECRET_TOKEN=%s\n' "$(tr -dc A-Za-z0-9 < /dev/urandom 2> /dev/null|head -c32)" > ${cfg.statePath}/tmp/secrets
```
