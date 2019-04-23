From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 04:04:50 +0000
Message-ID: <55413.rc277511605@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277511605
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +        ProtectSystem = "strict";
> +        WorkingDirectory = cfg.dataFolder;
> +        ReadWriteDirectories = cfg.dataFolder;
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        StateDirectory = mkIf (cfg.dataFolder == "/var/lib/bitwarden_rs") "bitwarden_rs";
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ configFile ];

This isn't needed, because `configFile` is already part of the unit definition via `EnvironmentFile`. `restartTriggers` is only needed when changes to its arguments normally wouldn't change the unit file.
