From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 12:46:34 +0000
Message-ID: <36927.rc175287915@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175266180@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175266180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175287915
X-GitHub-Login: bjornfor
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

I prefer to drop support for braces / borg placeholders in the archiveName. I think the interface becomes simpler. Yes, an option to specify the datetime format is a good idea.
