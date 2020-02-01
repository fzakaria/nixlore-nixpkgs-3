From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restic fixes: pruning, process substitution (take 2)
Date: Sat, 01 Feb 2020 04:01:36 +0000
Message-ID: <78886.rc373755990@nixpkgs.nixlore.dev>
In-Reply-To: <78886.rc373188370@nixpkgs.nixlore.dev>
References: <78886@nixpkgs.nixlore.dev> <78886.rc373188370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78886#discussion_r373755990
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

> Also I don't think I'm quite ready to rely on the accepted solution in that forum thread, because of the quote from the docs later on: https://forum.restic.net/t/should-i-run-restic-check/1227/9

Yeah that's weird. fd0 is the main dev so we are supposed to be able to trust him. But he didn't bother to reply on the last comment.

Maybe we should ask him. It would be a shame to run an expansive operation like `check` daily until the next release.
