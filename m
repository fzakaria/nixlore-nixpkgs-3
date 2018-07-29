From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Sun, 29 Jul 2018 19:02:46 +0000
Message-ID: <44203.rc205983927@nixpkgs.nixlore.dev>
In-Reply-To: <44203.patch.0a2c4f2379a1@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.patch.0a2c4f2379a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r205983927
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

This process substitution looks rather uncommon. 
Do we really want this by default?
One can always override ExecStart in there own configuration by passing:

```
serviceConfig.ExecStart = [ "" "${resticCmd} backup ..." ];
```

The empty string overrides the previous definition.
