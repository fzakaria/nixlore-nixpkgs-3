From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Tue, 10 Mar 2020 18:15:38 +0000
Message-ID: <81940.rc390516667@nixpkgs.nixlore.dev>
In-Reply-To: <81940.patch.641b94bdd0b5@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev> <81940.patch.641b94bdd0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#discussion_r390516667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -76,9 +78,64 @@ in
> [...]
>  
> +      configFile = mkOption {
> +        type = types.path;
> +        default = settingsFile;
> +        defaultText = "settingsFile";
> +        description = ''
> +          Override the configuration file used by MySQL. By default,
> +          NixOS generates one automatically.

How about `By default, NixOS generates one automatically from <option>services.mysql.settings</option>`
