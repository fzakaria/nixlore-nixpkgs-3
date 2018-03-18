From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 17:46:21 +0000
Message-ID: <36927.rc175297047@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175297047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,566 @@
> [...]
> +        # Only run when no other process is using CPU or disk
> +        CPUSchedulingPolicy = "idle";
> +        IOSchedulingClass = "idle";
> +        ProtectSystem = "strict";
> +        ReadWritePaths =
> +          [ "${userHome}/.config/borg" "${userHome}/.cache/borg" ]
> +          # Borg needs write access to repo if it is not remote
> +          ++ optional (isPath cfg.repo) cfg.repo;

A thing I just noticed: If you specify a relative path for `cfg.repo`, this will not trigger and borg won't have access to the repo. I think I should add a fancier test for `isPath`, e.g. check if no `:` is contained. It appears like all of
```
borg init -e none foo:bar
borg init -e none foo\:bar
borg init -e none foo\\:bar
```
try to use SSH. So I don't see a possibility for using a relative path with a colon. I however did not read completely through https://github.com/borgbackup/borg/issues/1705 and https://github.com/borgbackup/borg/pull/1710.
