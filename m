From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gogs service password handling improvements
Date: Mon, 01 May 2017 08:05:41 +0000
Message-ID: <25116.rc114107466@nixpkgs.nixlore.dev>
In-Reply-To: <25116.rc112833072@nixpkgs.nixlore.dev>
References: <25116@nixpkgs.nixlore.dev> <25116.rc112833072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25116#discussion_r114107466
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

@Mic92: I think we are OK from the NixOS module side. I have changed it so that `SECRET_KEY` is only generated on the first start. After checking the Gogs code I have found that `SECRET_KEY` is used for 2-factor auth and CSRF token generation. Session cookies are generated from user password + random.
