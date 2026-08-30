From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 01:50:00 +0000
Message-ID: <533760.rc3888200426@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3888200426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830015000.Bh-8qr3et8T-oyvt6wTkez265WIOq6CT4_0p9Gfi5qg@z>

> diff --git a/nixos/modules/services/web-apps/oxibooru.nix b/nixos/modules/services/web-apps/oxibooru.nix
> @@ -0,0 +1,387 @@
> [...]
> +            export OXIBOORU_SMTP_PASS=$(<$CREDENTIALS_DIRECTORY/smtp)
> +          ''}
> +          install -m0640 ${cfg.server.package.src}/config.toml.dist ${cfg.dataDir}/config.toml.dist
> +          touch ${cfg.dataDir}/config.toml
> +          chmod 0640 ${cfg.dataDir}/config.toml
> +          ${lib.getExe pkgs.envsubst} -i ${configFile} -o ${cfg.dataDir}/config.toml
> +          ${lib.getExe pkgs.envsubst} -i ${envFile} -o ${cfg.dataDir}/.env
> +          ${lib.getExe cfg.server.package} --config-path=${cfg.dataDir}/config.toml --env-path=${cfg.dataDir}/.env --ffmpeg-path=${lib.getExe pkgs.ffmpeg}

```suggestion
          exec ${lib.getExe cfg.server.package} --config-path=${cfg.dataDir}/config.toml --env-path=${cfg.dataDir}/.env --ffmpeg-path=${lib.getExe pkgs.ffmpeg-headless}
```
