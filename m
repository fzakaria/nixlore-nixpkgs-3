From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: wrap `healthchecks-manage` with systemd-run
Date: Mon, 28 Dec 2026 22:57:28 +0000
Message-ID: <606231.rc5079777488@nixpkgs.nixlore.dev>
In-Reply-To: <606231.patch.208322948483@nixpkgs.nixlore.dev>
References: <606231@nixpkgs.nixlore.dev> <606231.patch.208322948483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606231#discussion_r5079777488
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -25,15 +25,29 @@ let
> [...]
> +          "--uid=${cfg.user}"
> +          "--gid=${cfg.group}"
> +          "--property=EnvironmentFile=${environmentFile}"
> +        ]
> +        ++ lib.optional (cfg.settingsFile != null) "--property=EnvironmentFile=${cfg.settingsFile}"
> +        ++ [
> +          "--property=ReadWritePaths=${cfg.dataDir}"
> +          "--pty"

Just be careful as some programs act weird if you give it a pty versus just doing `--pipe`
