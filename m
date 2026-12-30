From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 16:48:24 +0000
Message-ID: <581672.rc5100633756@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100415104@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100415104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100633756
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230164824.KOe-RGv4xKPbxRwVhpSR2NRBvOEH8szwrPk7edN4_lc@z>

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

I would assume both past and current you are quite competent haha. IIRC the line comes from upstream's example unit file, and, to be fair to upstream. it is a bit counter-intuitive.
