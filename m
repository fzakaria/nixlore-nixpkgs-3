From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Thu, 02 Aug 2018 21:26:47 +0000
Message-ID: <43792.rc207380119@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207380119
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -47,16 +77,40 @@ in with lib; {
> [...]
>        preStart = ''
> -        # Ensure folder exists and permissions are correct
> -        mkdir -p ${escapeShellArg cfg.dataDir}/images
> +        # Ensure folder exists or create it and permissions are correct
> +        mkdir -p ${escapeShellArg cfg.dataDir}/{.hydron,images}
> +        cp ${pkgs.hydron}/share/hydron/db_conf.json ${escapeShellArg cfg.dataDir}/.hydron
> +        sed -i "s/user=hydron password=hydron dbname=hydron sslmode=disable/$(cat ${escapeShellArg cfg.postgresArgsFile})/g" \
> +          ${escapeShellArg cfg.dataDir}/.hydron/db_conf.json

Since this `db_conf.json` file gets copied every time, I think it's better to build the file with Nix instead and have it be a symlink to the Nix-built version. Then the user won't think of modifying it. Something like

```
ln -s ${pkgs.runCommand "db_conf.json" {} "cp && sed"} ${cfg.dataDir}/.hydron/db_conf.json
```
