From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 16:24:04 +0000
Message-ID: <37897.rc177487812@nixpkgs.nixlore.dev>
In-Reply-To: <37897.rc177276489@nixpkgs.nixlore.dev>
References: <37897@nixpkgs.nixlore.dev> <37897.rc177276489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897#discussion_r177487812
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

I've traced back my email exchange with tarsnap developers and my possible thought process, which runs like this:

1. Lock `lockf` which is a lock `tarsnap` also uses;
2. Check if `firstrun` exists. This is our own lock that is used to force systemd services to order themselves;
3. If it doesn't exist create and lock it; we need to release our lock on `lockf` for `tarsnap` to do its job;
4. When it's done we relock `lockf` (I likely did this for consistency -- it shouldn't be needed);

Then we perform the operation itself, locking `firstrun` in process.

While `tarsnap --fsck` still starts `lockf` isn't locked; that's why we keep `firstrun` locked to avoid a race condition when other operation can start before it. `lockf` itself is locked so that we can check if `firstrun` exists to decide if `--fsck` is needed. Hence double locking -- this should have been commented in the code.

Perhaps this can be simplified somehow?

EDIT: First message was inconsistent babble because I was thinking while writing :D
