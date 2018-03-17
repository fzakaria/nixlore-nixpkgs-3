From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 18:35:04 +0000
Message-ID: <36927.rc175266180@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175266180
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

This prunes all archives. I think it should only prune archives created by this job. The problem is knowing which archive prefix to use, given the current module interface. (We could solve the borg placeholder thing by disallowing curly brackets in archive name, checked at build time?)
