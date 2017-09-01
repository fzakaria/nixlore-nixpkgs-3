From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea module: init at 1.1.3
Date: Fri, 01 Sep 2017 15:23:22 +0000
Message-ID: <28851.rc136600413@nixpkgs.nixlore.dev>
In-Reply-To: <28851.patch.d11b7042f6c9@nixpkgs.nixlore.dev>
References: <28851@nixpkgs.nixlore.dev> <28851.patch.d11b7042f6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28851#discussion_r136600413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -0,0 +1,405 @@
> [...]
> +
> +    services.postgresql = mkIf useLocalPostgresqlDatabase {
> +      enable = true;
> +    };
> +
> +    system.activationScripts.gitea = ''
> +      mkdir -p ${cfg.stateDir}
> +      chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}

This might be an expensive operation (if a lot git repositories are present). Since you have allocated static uid/gid number, please only change permission of the root state directory:

```
install -d -g ${cfg.group} -o ${cfg.user} ${cfg.stateDir}
```
