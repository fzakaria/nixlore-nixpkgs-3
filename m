From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gogs service password handling improvements
Date: Sun, 23 Apr 2017 14:11:15 +0000
Message-ID: <25116.rc112835037@nixpkgs.nixlore.dev>
In-Reply-To: <25116.rc112833072@nixpkgs.nixlore.dev>
References: <25116@nixpkgs.nixlore.dev> <25116.rc112833072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25116#discussion_r112835037
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
> @@ -164,13 +178,19 @@ in
> [...]
>          # copy custom configuration and generate a random secret key if needed
>          ${optionalString (cfg.useWizard == false) ''
>            mkdir -p ${cfg.stateDir}/custom/conf
> -          cp -f ${configFile} ${cfg.stateDir}/custom/conf/app.ini
> -          KEY=$(head -c 16 /dev/urandom | tr -dc A-Za-z0-9)
> -          sed -i "s,#secretkey#,$KEY,g" ${cfg.stateDir}/custom/conf/app.ini
> +          cp -f ${configFile} ${runConfig}
> +          KEY=$(head -c 16 /dev/urandom | base64)

I have pushed a fix to generate the key first time, but am now slightly concerned that the `SECRET_KEY` setting isn't being used.
