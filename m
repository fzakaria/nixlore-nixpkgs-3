From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Mon, 06 Aug 2018 11:45:04 +0000
Message-ID: <44203.rc207862597@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc207861396@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc207861396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r207862597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -121,6 +149,29 @@ with lib;
> [...]
>            connectTo = elemAt (splitString ":" backup.repository) 1;
>            resticCmd = "${pkgs.restic}/bin/restic${extraOptions}";
> +          filesFromTmpFile = "/tmp/restic-backup-${name}-files";
> +          preStartInit = if backup.initialize
> +                         then "${resticCmd} snapshots || ${resticCmd} init"
> +                         else "";
> +          preStartFiles = if backup.dynamicFilesFromCmd != null
> +                          then "${backup.dynamicFilesFromCmd} > ${filesFromTmpFile}"

Then also more complex expressions that spawn across multiple lines work:

```
find /home/matt/git -type d -name .git
find /home/matt/homework -type d -name .zip
```
