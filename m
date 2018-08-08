From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Wed, 08 Aug 2018 01:11:35 +0000
Message-ID: <44203.rc208430448@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc207862084@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc207862084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r208430448
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -121,6 +149,29 @@ with lib;
>            extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
>            connectTo = elemAt (splitString ":" backup.repository) 1;
>            resticCmd = "${pkgs.restic}/bin/restic${extraOptions}";
> +          filesFromTmpFile = "/tmp/restic-backup-${name}-files";

hm ... `PrivateTmp` sounds better than `RuntimeDirectory`, no?  (Didn't know about either of them until you mentioned it, though -- thanks!)
