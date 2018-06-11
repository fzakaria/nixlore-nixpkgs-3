From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various nixos/gitlab fixes
Date: Mon, 11 Jun 2018 12:17:28 +0000
Message-ID: <41495.rc194382741@nixpkgs.nixlore.dev>
In-Reply-To: <41495.patch.340da00feb62@nixpkgs.nixlore.dev>
References: <41495@nixpkgs.nixlore.dev> <41495.patch.340da00feb62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41495#discussion_r194382741
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -560,6 +560,7 @@ in {
>          mkdir -p ${cfg.statePath}/tmp/sockets
>          mkdir -p ${cfg.statePath}/shell
>          mkdir -p ${cfg.statePath}/db
> +        mkdir -p ${cfg.statePath}/uploads

Are you sure that this is necessary, as far as I had understood `uploads.storage_path = cfg.statePath;` in the config above should have made it possible to remove this. How did you trigger an error?
