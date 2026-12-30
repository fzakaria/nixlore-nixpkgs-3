From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 10:18:30 +0000
Message-ID: <581672.rc5096828185@nixpkgs.nixlore.dev>
In-Reply-To: <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5096828185
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230101830.jikX83uQXgZk9Zrjrno_L78JSde0g18M8kPqMuyJ1s8@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -67,15 +121,16 @@ in
> [...]
>            Group = cfg.group;
>            ExecReload = "${getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
> -          ExecStart = utils.escapeSystemdExecArgs [
> -            (getExe cfg.package)
> -            "--config=${configFile}"
> -          ];
> +          ExecStart = "${getExe cfg.package} ${
> +            toCommandLineShellGNU { } { config = "%S/%N/unpackerr.toml"; }

Nit: similarly, this is a longer spelling of something that would probably be simpler if written explicitly.
