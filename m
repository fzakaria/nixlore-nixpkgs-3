From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857447@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.70c0c4de9152@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.70c0c4de9152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857447
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.06SXiQWc_nrMvHT-R-2YjBFfc8XIPvO1-vpjbyypGno@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +            "${lib.getExe cfg.package} server --log-std "
> +            + lib.escapeShellArgs (
> +              [
> +                "--data"
> +                cfg.stateDir
> +              ]
> +              ++ cfg.extraFlags
> +            );

nit: prefer `utils.escapeSystemdExecArgs` for systemd `ExecStart`:

```suggestion
          ExecStart = utils.escapeSystemdExecArgs (
            [
              (lib.getExe cfg.package)
              "server"
              "--log-std"
              "--data"
              cfg.stateDir
            ]
            ++ cfg.extraFlags
          );
```
