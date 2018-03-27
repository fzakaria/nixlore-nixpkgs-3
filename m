From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 16:30:12 +0000
Message-ID: <37897.rc177489635@nixpkgs.nixlore.dev>
In-Reply-To: <37897.rc177276489@nixpkgs.nixlore.dev>
References: <37897@nixpkgs.nixlore.dev> <37897.rc177276489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897#discussion_r177489635
X-GitHub-Login: abbradar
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

To answer @mkaito -- this locking doesn't abort units, it properly orders them instead. I don't think it's a good idea to make a backup unit abort if another one is already running.
