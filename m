From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Fri, 03 Aug 2018 15:36:50 +0000
Message-ID: <43792.rc207585117@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207585117
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -77,18 +80,17 @@ in with lib; {
> [...]
> -    services.hydron.postgresArgsFile = mkDefault (toString (pkgs.writeTextFile {
> -      name = "hydron-postgres-args";
> -      text = cfg.postgresArgs;
> -    }));
> +    security.sudo.enable = cfg.enable;
> +    services.postgresql.enable = cfg.enable;
> +    services.hydron.passwordFile = mkDefault (pkgs.writeText "hydron-password-file" cfg.password);
> +    services.hydron.password = mkDefault ("hydron");

No need to set the default here, put it into the option directly. The mkDefault thing is only needed when the default depends on another option value.
