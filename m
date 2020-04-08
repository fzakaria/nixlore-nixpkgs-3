From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: init
Date: Wed, 08 Apr 2020 12:21:02 +0000
Message-ID: <84578.rc405481621@nixpkgs.nixlore.dev>
In-Reply-To: <84578.patch.5844ea85c3ad@nixpkgs.nixlore.dev>
References: <84578@nixpkgs.nixlore.dev> <84578.patch.5844ea85c3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84578#discussion_r405481621
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    users = {
> +      groups.meilisearch.gid = config.ids.gids.meilisearch;
> +      users.meilisearch = {
> +        uid = config.ids.uids.meilisearch;
> +        description = "MeiliSearch daemon user";
> +        home = cfg.dbPath;
> +        createHome = true;

Use either `serviceConfig.StateDirectory` or `systemd.tmpfiles.rules` to provision these types of directories.
