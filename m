From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Mon, 30 Jul 2018 02:51:29 +0000
Message-ID: <44203.rc206004009@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc205983927@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc205983927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r206004009
X-GitHub-Login: jerith666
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

I agree it's a bit wonky.  But I couldn't see another way to achieve my use case, which is dynamically finding all the `.git` folders I want to back up.  So my nix expression has:
```
      paths = [ "/home/matt/.bitcoin/wallet.dat" ];
      extraBackupArgs = [ "-v" "--files-from <(find /home/matt/git -type d -name .git)" ];
```
... which produces:
```
ExecStart=/nix/store/qckz...-bash-4.4-p19/bin/bash -c '/nix/store/griv...-restic-0.9.0-bin/bin/restic backup -v --files-from <(find /home/matt/git -type d -name .git) /home/matt/.bitcoin/wallet.dat'
```
If I roll my own `ExecStart` line then I have to reproduce the `${extraOptions}` handling (which is admittedly pretty easy ...).
