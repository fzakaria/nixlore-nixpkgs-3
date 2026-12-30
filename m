From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 16:40:02 +0000
Message-ID: <581672.rc5100553935@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100415104@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100415104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100553935
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230164002.PQGioZgFHwcJyTeOtGP2HH6c8NWw-2SF90SU1IojYRQ@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,211 @@
> [...]
> -            "--config=${configFile}"
> -          ];
> +          ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
> +          ExecStart = "${getExe cfg.package} --config=%S/%N/unpackerr.toml";
> +          LogsDirectory = mkIf (!isNull cfg.logDir) "%N";
> +          StateDirectory = "%N";
>            Restart = "always";
> -          RestartSec = 10;

Didn't know the default was 100ms and basically I assumed past me was competent. I guess I never bothered checking what was the limit interval and just set RestartSec high to give the system breathing room before retrying, but that would keep going forever.
