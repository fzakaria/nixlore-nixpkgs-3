From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add s3CredentialsFile option
Date: Fri, 01 Jun 2018 10:02:29 +0000
Message-ID: <41343.rc192351661@nixpkgs.nixlore.dev>
In-Reply-To: <41343.patch.c61aad65744c@nixpkgs.nixlore.dev>
References: <41343@nixpkgs.nixlore.dev> <41343.patch.c61aad65744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41343#discussion_r192351661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -134,6 +142,8 @@ with lib;
>              Type = "oneshot";
>              ExecStart = "${resticCmd} backup ${concatStringsSep " " backup.extraBackupArgs} ${concatStringsSep " " backup.paths}";
>              User = backup.user;
> +          } // optionalAttrs (backup.s3CredentialsFile != "") {

With the new default it can be compared with null instead of empty string.
