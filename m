From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_12: init at 12.0
Date: Fri, 11 Oct 2019 17:33:25 +0000
Message-ID: <70984.patch.55d1c2e155a0@nixpkgs.nixlore.dev>
In-Reply-To: <70984@nixpkgs.nixlore.dev>
References: <70984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70984/commits/55d1c2e155a0a8c17c78a0d2c438f5edf5173e26
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/postgresql.nix              | 1 +
 pkgs/servers/sql/postgresql/default.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix         | 1 +
 3 files changed, 11 insertions(+)

diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index ae5d6d095ea2..9e8b8c142af0 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -34,6 +34,7 @@ let
 
         services.postgresqlBackup.enable = true;
         services.postgresqlBackup.databases = optional (!backup-all) "postgres";
+        services.postgresqlBackup.pgdumpOptions = "-Cb";
       };
 
     testScript = let
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 0ca6f35ae7ad..314583dd4e9e 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -82,7 +82,9 @@ let
       ''
         moveToOutput "lib/pgxs" "$out" # looks strange, but not deleting it
         moveToOutput "lib/libpgcommon.a" "$out"
+        moveToOutput "lib/libpgcommon_shlib.a" "$out"
         moveToOutput "lib/libpgport.a" "$out"
+        moveToOutput "lib/libpgport_shlib.a" "$out"
         moveToOutput "lib/libecpg*" "$out"
 
         # Prevent a retained dependency on gcc-wrapper.
@@ -200,4 +202,11 @@ in self: {
     inherit self;
   };
 
+  postgresql_12 = self.callPackage generic {
+    version = "12.0";
+    psqlSchema = "12";
+    sha256 = "1ijm13gx1d9ai09n26nbdc77n9b8akh6pj21yy9vfn7p2mr3k8nd";
+    this = self.postgresql_12;
+    inherit self;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0c7396e6af0..d82b7c59b1ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15097,6 +15097,7 @@ in
     postgresql_9_6
     postgresql_10
     postgresql_11
+    postgresql_12
   ;
   postgresql = postgresql_11.override { this = postgresql; };
   postgresqlPackages = recurseIntoAttrs postgresql.pkgs;
