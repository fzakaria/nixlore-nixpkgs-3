From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db-backup: init at 1.0
Date: Wed, 11 Dec 2019 11:32:47 +0000
Message-ID: <75493.patch.88e30f7e4302@nixpkgs.nixlore.dev>
In-Reply-To: <75493@nixpkgs.nixlore.dev>
References: <75493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75493/commits/88e30f7e43027ffc02c0bcce04ef0c1efb0013da
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/db/default.nix | 37 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/backup/db/default.nix

diff --git a/pkgs/tools/backup/db/default.nix b/pkgs/tools/backup/db/default.nix
new file mode 100644
index 000000000000..a8855cb4d734
--- /dev/null
+++ b/pkgs/tools/backup/db/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "db";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "infostreams";
+    repo = pname;
+    rev = version;
+    sha256 = "1apl7v619fgfmafdhi4lf2sg313fycy1sbivwslj5icmbpmrgmy4";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/db}
+    mv bin db $out/share/db
+    ln -s $out/share/db/db $out/bin/db
+  '';
+
+  meta = with lib; {
+    description = "Version control for databases";
+    longDescription = ''
+      With DB you can very easily save, restore, and archive snapshots of your
+      database from the command line. It supports connecting to different
+      database servers (for example a local development server and a staging or
+      production server) and allows you to load a database dump from one
+      environment into another environment.
+    '';
+    homepage = "https://github.com/infostreams/db";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1e5c1760f78..c9cb5cdb891f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1519,6 +1519,8 @@ in
 
   datovka = libsForQt5.callPackage ../applications/networking/datovka { };
 
+  db-backup = callPackage ../tools/backup/db { };
+
   dconf = callPackage ../development/libraries/dconf { };
 
   ddar = callPackage ../tools/backup/ddar { };
