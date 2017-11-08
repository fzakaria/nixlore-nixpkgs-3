From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 08 Nov 2017 21:36:44 +0000
Message-ID: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a rewrite of the cassandra module as described in #31349.

###### Things done

Cassandra succesfully starts in a container with the following expression:
``` nix
  containers.cassandra =
    { privateNetwork = true;
      config =
        { config, pkgs, callPackage, ... }:
        {
          imports =
            [ /path/to/nixpkgs/nixos/modules/services/databases/cassandra.nix
            ];

          nixpkgs.config.allowUnfree = true;
           
          ids.uids.cassandra = 284;
          ids.gids.cassandra = 284;

          services.cassandra.enable = true;
          services.cassandra.package =
            pkgs.callPackage /path/to/nixpkgs/pkgs/servers/nosql/cassandra/3.11.nix {
              jre = pkgs.jre8;
            };
          services.cassandra.extraConfig =
           { commitlog_sync_batch_window_in_ms = 3;
           };
        };
    };
```

The module surely needs some further refinements. But it's a start. :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31410
base-commit: 90e1bccdaff0b24501d6a7e9d9b09574ee335870
