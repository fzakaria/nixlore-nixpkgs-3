From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add minAge setting to nixos borgbackup options
Date: Tue, 08 Sep 2020 19:51:36 +0000
Message-ID: <85696.rc485159280@nixpkgs.nixlore.dev>
In-Reply-To: <85696.patch.9fa1d8866dc8@nixpkgs.nixlore.dev>
References: <85696@nixpkgs.nixlore.dev> <85696.patch.9fa1d8866dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85696#discussion_r485159280
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -42,6 +42,24 @@ let
>        ${cfg.postInit}
>      fi
>    '' + ''
> +    # Check if the backup is old enough.
> +    now=$(date +%s)

maybe we could add the check only if minAge != 0?
