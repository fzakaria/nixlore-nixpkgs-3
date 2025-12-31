From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Wed, 31 Dec 2025 00:17:56 +0000
Message-ID: <473285.rc2654346108@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2654346108
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251231001756.2vEyeNRZB9KB8eaOu2HIxVgFgQkr1Cf5agFbDJtRmGE@z>

> diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
> @@ -0,0 +1,188 @@
> [...]
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "jelu";
> +        StateDirectoryMode = "0750";
> +        WorkingDirectory = cfg.dataDir;
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = "${cfg.package}/bin/jelu --spring.config.additional-location=file:${configFile}";

since you are setting `mainProgram`
```suggestion
        ExecStart = "${lib.getExe cfg.package} --spring.config.additional-location=file:${configFile}";
```
