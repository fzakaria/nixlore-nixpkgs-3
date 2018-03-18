From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 11:43:02 +0000
Message-ID: <36927.rc175286032@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175266180@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175266180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175286032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,557 @@
> [...]
> +    borg rename "::$lastArchive" "''${lastArchive%.failed}"
> +  '' + ''
> +    ${cfg.postCreate}
> +  '' + optionalString (cfg.prune.keep != { }) ''
> +    borg prune \
> +      ${mkKeepArgs cfg} \
> +      $extraPruneArgs
> +    ${cfg.postPrune}

Or I can add a warning and tell people to use e.g. `--prefix` in `extraPruneArgs` if they back up from multiple machines.
