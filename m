From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sun, 12 Apr 2020 20:52:50 +0000
Message-ID: <76723.rc407250807@nixpkgs.nixlore.dev>
In-Reply-To: <76723.rc404638386@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.rc404638386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r407250807
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,56 +4,111 @@ with lib;
> [...]
> +  staticConfigFile =
> +    if cfg.staticConfigFile == null then
> +      pkgs.runCommand "config.toml" {
> +        buildInputs = [ pkgs.yj ];
> +        preferLocalBuild = true;
> +      } ''
> +        yj -jt -i \
> +          < ${pkgs.writeText "static_config.json" (builtins.toJSON (recursiveMerge [cfg.staticConfigOptions { providers.file.filename = "${dynamicConfigFile}";}]))} \

Agreed, I've used nixfmt to format the whole file.
