From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 07:30:28 +0000
Message-ID: <51306.rc238551467@nixpkgs.nixlore.dev>
In-Reply-To: <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238551467
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +            User = cfg.user;
> +            PermissionsStartOnly = true;
> +
> +            Restart = "always";
> +            TimeoutStopSec="60";
> +            RestartSec="10";
> +            StandardOutput="syslog";
> +            StandardError="syslog";

Probably use ` = ` instead of `=`, but that aside, why force the use of `syslog` here? Users can still decide for themselves in `journald.conf` whether they want this to be logged to syslog.
