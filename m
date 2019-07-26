From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zfs replication
Date: Fri, 26 Jul 2019 06:51:33 +0000
Message-ID: <65407.rc307608875@nixpkgs.nixlore.dev>
In-Reply-To: <65407.patch.bdd7b5a3abbc@nixpkgs.nixlore.dev>
References: <65407@nixpkgs.nixlore.dev> <65407.patch.bdd7b5a3abbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65407#discussion_r307608875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/zfs-replication.nix b/nixos/modules/services/backup/zfs-replication.nix
> @@ -0,0 +1,90 @@
> +{ lib, pkgs, config, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.zfs.autoReplication;
> +  recursive = if cfg.recursive then " --recursive" else "";
> +  followDelete = if cfg.followDelete then " --follow-delete" else "";

```suggestion
  followDelete = optionalString (cfg.followDelete) " --follow-delete";
```
