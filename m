From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/61] nixpkgs: deprecate the badly named 'postgresql100' attribute
Date: Tue, 10 Apr 2018 18:23:31 +0000
Message-ID: <38698.patch.677c607d63f4@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/677c607d63f4615372f5a9bca2e3c24ad7eb7fbb
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #38616. This is a minor issue, and for now we keep around the
old attribute name with a warning to tell people how to switch.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/postgis.nix                 | 2 +-
 pkgs/servers/sql/postgresql/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix         | 9 ++++++++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/postgis.nix b/nixos/tests/postgis.nix
index f8b63c5b6a27..0ff880e7aa52 100644
--- a/nixos/tests/postgis.nix
+++ b/nixos/tests/postgis.nix
@@ -9,7 +9,7 @@ import ./make-test.nix ({ pkgs, ...} : {
       { pkgs, ... }:
 
       {
-        services.postgresql = let mypg = pkgs.postgresql100; in {
+        services.postgresql = let mypg = pkgs.postgresql10; in {
             enable = true;
             package = mypg;
             extraPlugins = [ (pkgs.postgis.override { postgresql = mypg; }) ];
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index bccd54ca4ba8..ecbaa1cc1b08 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -123,7 +123,11 @@ in {
     sha256 = "09l4zqs74fqnazdsyln9x657mq3wsbgng9wpvq71yh26cv2sq5c6";
   };
 
-  postgresql100 = common {
+  # NOTE: starting with PostgreSQL 10, the versioning scheme changed from
+  # <supermajor>.<major>.<minor> to <major>.<minor>. Thus there is no longer a
+  # 3rd component, and we should name attributes following only the major
+  # number.
+  postgresql10 = common {
     version = "10.5";
     psqlSchema = "10.0";
     sha256 = "04a07jkvc5s6zgh6jr78149kcjmsxclizsqabjw44ld4j5n633kc";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 182eb55557e9..92f56dab7891 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13357,7 +13357,14 @@ with pkgs;
     postgresql94
     postgresql95
     postgresql96
-    postgresql100;
+    postgresql10;
+
+  # TODO FIXME: this name is a misnomer (see #38616), but might be in use in
+  # the wild. leave it for now, but remove this after 18.09 is released; it was
+  # already in 18.03 and it's too late for that, so we should keep it around
+  # for at least one more release as the 10.x series sees more updates.
+  postgresql100 = builtins.trace "The 'postgresql100' attribute was badly misnamed, and is deprecated; use 'postgresql10' instead"
+    postgresql10;
 
   postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
 
