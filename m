From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restic fixes: pruning, process substitution (take 2)
Date: Thu, 30 Jan 2020 20:55:03 +0000
Message-ID: <78886.rc373188370@nixpkgs.nixlore.dev>
In-Reply-To: <78886.patch.5ad71cfe84a4@nixpkgs.nixlore.dev>
References: <78886@nixpkgs.nixlore.dev> <78886.patch.5ad71cfe84a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78886#discussion_r373188370
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -134,25 +162,41 @@ in
> [...]
>            resticCmd = "${pkgs.restic}/bin/restic${extraOptions}";
> +          filesFromTmpFile = "/run/restic-backups-${name}/includes";
> +          backupPaths = if (backup.dynamicFilesFrom == null)
> +                        then concatStringsSep " " backup.paths
> +                        else "--files-from ${filesFromTmpFile}";
> +          pruneCmd = optional (builtins.length backup.pruneOpts > 0) [
> +            ( resticCmd + " forget --prune " + (concatStringsSep " " backup.pruneOpts) )
> +            ( resticCmd + " check" )

I'm not 100% sure but I think check is not needed when running prune.
Check https://forum.restic.net/t/should-i-run-restic-check/1227

but it seems some people might want to run check --read-data from time to time.
