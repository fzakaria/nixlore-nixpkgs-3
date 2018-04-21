From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 21 Apr 2018 07:58:45 +0000
Message-ID: <38948.rc183203515@nixpkgs.nixlore.dev>
In-Reply-To: <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r183203515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,133 @@
> [...]
> +          '';
> +          example = "postgresql";
> +        };
> +        extraArguments = mkOption {
> +          type = types.listOf types.str;
> +          default = [];
> +          description = ''
> +            Extra arguments to append to the restic command.

Since this is "appended" (not really) to all restic commands (`init` and `backup`), I think it's impossible to add backup-only options like `--exclude-caches`. That should however be possible.
As it was done for the borg service, I suggest adding `extraInitArgs` and `extraBackupArgs` options.
