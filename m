From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/61] nixpkgs/nixos: switch to PostgreSQL 10 by default
Date: Tue, 10 Apr 2018 18:23:48 +0000
Message-ID: <38698.patch.87ccdbe548b8@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/87ccdbe548b8fb719f184243cb68d6a9d1bdb169
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/services/databases/postgresql.nix | 3 ++-
 pkgs/top-level/all-packages.nix                 | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 77e5a0c3ddc5..07ff6989057e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -233,7 +233,8 @@ in
       # Note: when changing the default, make it conditional on
       # ‘system.stateVersion’ to maintain compatibility with existing
       # systems!
-      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then pkgs.postgresql96Packages
+      mkDefault (if versionAtLeast config.system.stateVersion "18.09" then pkgs.postgresql10Packages
+            else if versionAtLeast config.system.stateVersion "17.09" then pkgs.postgresql96Packages
             else if versionAtLeast config.system.stateVersion "16.03" then pkgs.postgresql95Packages
             else pkgs.postgresql94Packages);
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f65c33f2a34..1a5b730ffbc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13337,7 +13337,7 @@ with pkgs;
     postgresql10Packages;
 
   # the default postgres version + package set
-  postgresqlPackages = postgresql96Packages;
+  postgresqlPackages = postgresql10Packages;
   postgresql         = postgresqlPackages.postgresql;
 
   # named attributes for non-default versions of postgresql by itself.
