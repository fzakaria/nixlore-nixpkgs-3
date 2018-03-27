From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 15:31:32 +0000
Message-ID: <37897.rc177469529@nixpkgs.nixlore.dev>
In-Reply-To: <37897.rc177276489@nixpkgs.nixlore.dev>
References: <37897@nixpkgs.nixlore.dev> <37897.rc177276489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897#discussion_r177469529
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -329,7 +345,50 @@ in
> [...]
> +          lastArchive = ''$(${tarsnap} --list-archives | sort | tail -1)'';
> +          run = ''${tarsnap} -x -f "${lastArchive}" ${optionalString cfg.verbose "-v"}'';
> +
> +          in if (cfg.cachedir != null) then ''
> +            mkdir -p ${cfg.cachedir}
> +            chmod 0700 ${cfg.cachedir}
> +
> +            ( flock 9

As this module generates one service per archive, all with the same period, they all fire at the same time. The `flock` dance prevents locking issues while `--fsck` runs.

I have my doubts about the double `flock` just to have the unit abort, when you can presumably achieve the same thing with `flock -n`, but I did not write the original part, and it has no comments to the respect, so I'm unwilling to touch.

The part was introduced in [this commit](https://github.com/mkaito/nixpkgs/commit/15567e6d8e338f339e4fafada1362bdaa9612cb3) two years ago by @abbradar. Perhaps he is willing to comment on this.
