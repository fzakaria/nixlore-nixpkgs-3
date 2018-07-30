From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Mon, 30 Jul 2018 09:24:44 +0000
Message-ID: <44203.rc206066707@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc205983927@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc205983927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r206066707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -132,7 +151,7 @@ with lib;
>            restartIfChanged = false;
>            serviceConfig = {
>              Type = "oneshot";
> -            ExecStart = "${resticCmd} backup ${concatStringsSep " " backup.extraBackupArgs} ${concatStringsSep " " backup.paths}";
> +            ExecStart = [ "${pkgs.bash}/bin/bash -c '${resticCmd} backup ${concatStringsSep " " backup.extraBackupArgs} ${concatStringsSep " " backup.paths}'" ] ++ pruneCmd;

There is also `ExecStartPre` in systemd, which can be a shell script to create the file containing all backup directories.
