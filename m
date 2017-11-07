From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Tue, 07 Nov 2017 22:00:02 +0000
Message-ID: <31358.rc149516885@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc149502965@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc149502965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r149516885
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -598,21 +591,33 @@ in {
> [...]
> +        cp -f  ${pkgs.writeText "database.yml" databaseYml} ${cfg.statePath}/config/database.yml
> +        cp -f  ${pkgs.writeText "secrets.yml" secretsYml} ${cfg.statePath}/config/secrets.yml
>          ln -fs ${pkgs.writeText "unicorn.rb" unicornConfig} ${cfg.statePath}/config/unicorn.rb
>  
>          chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}/
>          chmod -R ug+rwX,o-rwx+X ${cfg.statePath}/
>  
> +        DBPASSWORD=$(cat ${cfg.databasePassword})

This quoting is needed for databasePassword to tolerate whitespace: ```DBPASSWORD=$(cat "${cfg.databasePassword}")```. The "outer" quoting is unneeded, as mentioned, although it looks a bit scary :-)
