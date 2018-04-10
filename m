From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/61] postgresqlPackages: add versionCheck passthru to extension builds for checking PostgreSQL compatibility
Date: Tue, 10 Apr 2018 18:23:38 +0000
Message-ID: <38698.patch.4eaf18bdfb3b@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/4eaf18bdfb3bfb9a1b8c551a1a33b8dee0adfea9
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not every PostgreSQL extension builds with every version we have available; for
instance, timescaledb is only available for PostgreSQL 9.6 and later.

To do this, extensions may use a 'passthru.versionCheck' attribute, which
should return 'true' if the extension can be built and used against the given
postgresql version. This avoids needless build failures and helps indicate
to the user that an extension is not available.

Unfortunately the PostgreSQL expression did not previously offer a 'version'
attribute to check against, so we must add it (as expected). This implies a
rebuild of the PostgreSQL derivations, unfortunately.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix  | 1 +
 pkgs/servers/sql/postgresql/packages.nix | 7 +++++--
 pkgs/top-level/all-packages.nix          | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 38f3bf083646..47022a9a3470 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -5,6 +5,7 @@ let
   common = { version, sha256, psqlSchema }:
    let atLeast = lib.versionAtLeast version; in stdenv.mkDerivation (rec {
     name = "postgresql-${version}";
+    inherit version;
 
     src = fetchurl {
       url = "mirror://postgresql/source/v${version}/${name}.tar.bz2";
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 6c40fb1dcf93..08774e5c918d 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -1,13 +1,16 @@
-{ pkgs }:
+{ pkgs, lib }:
 
 let
   postgresqlPackages = pkgs.callPackages ./default.nix {};
 
+  # Filter out any versions which fail a version check.
+  filterPackages = lib.filterAttrs (_: drv: drv.versionCheck or true);
+
   makePackageSet = postgresql:
     let
       callPackage = p: args: pkgs.callPackage p (args // { inherit postgresql; });
     in
-    {
+    filterPackages {
       # Convenience function for end-users to easily build packages against a specific
       # version.
       inherit callPackage;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13ad8e6ce0ab..9f65c33f2a34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13329,7 +13329,7 @@ with pkgs;
   ## ----- POSTGRESQL -------------------------------------------------------------------
 
   # all postgresql packages, including extensions
-  inherit (import ../servers/sql/postgresql/packages.nix { inherit pkgs; })
+  inherit (import ../servers/sql/postgresql/packages.nix { inherit pkgs lib; })
     postgresql93Packages
     postgresql94Packages
     postgresql95Packages
