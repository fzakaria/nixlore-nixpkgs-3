From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Tue, 04 Dec 2018 11:27:07 +0000
Message-ID: <47747.rc238623737@nixpkgs.nixlore.dev>
In-Reply-To: <47747.rc236881916@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.rc236881916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r238623737
X-GitHub-Login: florianjacob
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

Not for the basic connection of timer and service, if there is a service of the same name as the timer, it will activate it automatically.

> For each timer file, a matching unit file must exist, describing the unit to activate when the timer elapses. By default, a service by the same name as the timer (except for the suffix) is activated.
> 
> man systemd.timer

I can only guess that a `partOf` is used when a manual activation of the service should count as an activation in the timer's schedule or something like that. But as the service is fine with being startet at arbitrary intervals, that's fine in this case. Is there any other reason for `partOf` with timers? :thinking:
