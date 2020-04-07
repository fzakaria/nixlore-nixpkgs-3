From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Tue, 07 Apr 2020 08:42:03 +0000
Message-ID: <76723.rc404638386@nixpkgs.nixlore.dev>
In-Reply-To: <76723.patch.1f61fbf3260d@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.patch.1f61fbf3260d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r404638386
X-GitHub-Login: rnhmjoj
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

Can you break this line? It's really looong.
