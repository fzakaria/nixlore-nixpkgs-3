From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Wed, 08 Aug 2018 21:04:51 +0000
Message-ID: <44203.rc208735470@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc207862084@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc207862084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r208735470
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -121,6 +149,29 @@ with lib;
>            extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
>            connectTo = elemAt (splitString ":" backup.repository) 1;
>            resticCmd = "${pkgs.restic}/bin/restic${extraOptions}";
> +          filesFromTmpFile = "/tmp/restic-backup-${name}-files";

They are not mutual exclusive, but RuntimeDirectory has the advantage that root can at least without tricks access those. PrivateTmp is more meant for applications that we cannot not teach to use a different directory, while for RuntimeDirectory, each daemon gets its own path to use.
