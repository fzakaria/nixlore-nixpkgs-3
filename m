From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 00:41:12 +0000
Message-ID: <37897.rc177276489@nixpkgs.nixlore.dev>
In-Reply-To: <37897.patch.c515f7036ecd@nixpkgs.nixlore.dev>
References: <37897@nixpkgs.nixlore.dev> <37897.patch.c515f7036ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897#discussion_r177276489
X-GitHub-Login: lukateras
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

By the way, why one has to lock and write to files in cache dir? Seems like running `tarsnap --fsck` should be enough.
