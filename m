From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restic fixes: pruning, process substitution (take 2)
Date: Sat, 01 Feb 2020 03:09:12 +0000
Message-ID: <78886.rc373753708@nixpkgs.nixlore.dev>
In-Reply-To: <78886.rc373188370@nixpkgs.nixlore.dev>
References: <78886@nixpkgs.nixlore.dev> <78886.rc373188370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78886#discussion_r373753708
X-GitHub-Login: jerith666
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

found the problem with the missing newline, see https://github.com/jerith666/nixpkgs/commit/dc6616b190e0aa6670324ad5078b365dd39fd402
