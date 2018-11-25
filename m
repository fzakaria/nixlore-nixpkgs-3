From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Sun, 25 Nov 2018 11:08:53 +0000
Message-ID: <47747.rc236069131@nixpkgs.nixlore.dev>
In-Reply-To: <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r236069131
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -169,8 +183,37 @@ in {
> [...]
> +        # TODO: might get renamed to MATOMO_USER_PATH in future versions
> +        Environment = "PIWIK_USER_PATH=${dataDir}";
> +        ExecStart = "${cfg.package}/bin/matomo-console core:archive --url=https://${user}.${fqdn}";
> +      };
> +    };
> +
> +    systemd.timers."matomo-archive-processing" = mkIf cfg.periodicArchiveProcessing {
> +      description = "automatically archive matomo reports every hour";

```suggestion
      description = "Automatically archive Matomo reports every hour";
```
