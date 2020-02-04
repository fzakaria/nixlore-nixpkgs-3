From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restic fixes: pruning, process substitution (take 2)
Date: Tue, 04 Feb 2020 15:47:24 +0000
Message-ID: <78886.rc374752961@nixpkgs.nixlore.dev>
In-Reply-To: <78886.rc373188370@nixpkgs.nixlore.dev>
References: <78886@nixpkgs.nixlore.dev> <78886.rc373188370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78886#discussion_r374752961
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

My test passes with https://github.com/jerith666/nixpkgs/commit/dc6616b190e0aa6670324ad5078b365dd39fd402 . 

Do you think it would be a good idea to make running `restic check` optional for now? And figure out the true best practices from the upstream dev later.

EDIT: `check` is already optional. If I think it's running to often I can disable pruning and do it myself.
