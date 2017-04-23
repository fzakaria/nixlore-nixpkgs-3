From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: fix startup issue
Date: Sun, 23 Apr 2017 15:18:17 +0000
Message-ID: <25128.rc112837010@nixpkgs.nixlore.dev>
In-Reply-To: <25128.rc112832239@nixpkgs.nixlore.dev>
References: <25128@nixpkgs.nixlore.dev> <25128.rc112832239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25128#discussion_r112837010
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -91,7 +91,7 @@ in
>          # Copy the database skeleton files to /var/lib/plex/.skeleton
>          # See the the Nix expression for Plex's package for more information on
>          # why this is done.
> -        test -d "${cfg.dataDir}/.skeleton" || mkdir "${cfg.dataDir}/.skeleton"
> +        test -d "${cfg.dataDir}/.skeleton" || (mkdir "${cfg.dataDir}/.skeleton" && chown ${cfg.user}:${cfg.group} "${cfg.dataDir}/.skeleton")

I think the 'install' version will reset owner/group on the ".skeleton" directory should they be changed after creation.  Similar to running the chown part of the command unconditionally.

I don't remember the details of how this is used but I seem to recall not changing permissions of existing directory might be important? Dunno.
