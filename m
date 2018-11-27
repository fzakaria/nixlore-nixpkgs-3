From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Tue, 27 Nov 2018 23:01:04 +0000
Message-ID: <47747.rc236881916@nixpkgs.nixlore.dev>
In-Reply-To: <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r236881916
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -169,8 +187,37 @@ in {
> [...]
> +        ExecStart = "${cfg.package}/bin/matomo-console core:archive --url=https://${user}.${fqdn}";
> +      };
> +    };
> +
> +    systemd.timers."matomo-archive-processing" = mkIf cfg.periodicArchiveProcessing {
> +      description = "Automatically archive Matomo reports every hour";
> +
> +      wantedBy = [ "timers.target" ];

I always thought a `partOf = [ "matomo-archive-processing.service" ];` was needed too, but I guess not.
