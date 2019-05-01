From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: Unbreak the gitea-dump module
Date: Wed, 01 May 2019 20:20:44 +0000
Message-ID: <60669.patch.a4c0918fc416@nixpkgs.nixlore.dev>
In-Reply-To: <60669@nixpkgs.nixlore.dev>
References: <60669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60669/commits/a4c0918fc416af2f62f4ec05f72fda5bd158a0ac
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It tries to create /nix/store/hash-gitea/bin/custom when executed if
we don't define which directory to use.
---
 nixos/modules/services/misc/gitea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 6fd4183bd6b4..2c674ae1eedf 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -397,6 +397,7 @@ in
          USER = cfg.user;
          HOME = cfg.stateDir;
          GITEA_WORK_DIR = cfg.stateDir;
+         GITEA_CUSTOM = "${cfg.stateDir}/custom";
        };
 
        serviceConfig = {
