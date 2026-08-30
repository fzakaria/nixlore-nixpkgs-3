From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 01:49:37 +0000
Message-ID: <533760.rc3888199864@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3888199864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830014937.UKJu28p1DleRC5NiBy2wFliVWoROtSCr6G1OVHizQBo@z>

> diff --git a/nixos/modules/services/web-apps/oxibooru.nix b/nixos/modules/services/web-apps/oxibooru.nix
> @@ -0,0 +1,387 @@
> [...]
> +        serviceConfig = {
> +          LoadCredential = [
> +            "secret:${cfg.server.settings.secretFile}"
> +            "database:${cfg.database.passwordFile}"
> +          ]
> +          ++ (lib.optionals (cfg.server.settings.smtp.passwordFile != null) [
> +            "smtp:${cfg.server.settings.smtp.passwordFile}"
> +          ]);

```suggestion
          ++ lib.optionals (cfg.server.settings.smtp.passwordFile != null) [
            "smtp:${cfg.server.settings.smtp.passwordFile}"
          ];
```
