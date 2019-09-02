From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sqlite-replication: 3.27.2+replication3 -> 3.29.0+replication3
Date: Mon, 02 Sep 2019 16:26:34 +0000
Message-ID: <67955.patch.2e8f06efce02@nixpkgs.nixlore.dev>
In-Reply-To: <67955@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955/commits/2e8f06efce02c5b8f9ad4acb94f4c393719c8bd1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved expression from all-packages.nix
---
 .../libraries/sqlite-replication/default.nix  | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 22 ++--------------
 2 files changed, 27 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/libraries/sqlite-replication/default.nix

diff --git a/pkgs/development/libraries/sqlite-replication/default.nix b/pkgs/development/libraries/sqlite-replication/default.nix
new file mode 100644
index 000000000000..fe5630530a03
--- /dev/null
+++ b/pkgs/development/libraries/sqlite-replication/default.nix
@@ -0,0 +1,25 @@
+{ sqlite, fetchFromGitHub, tcl }:
+
+let
+  version = "3.29.0+replication3";
+  name = "sqlite-${version}";
+
+in sqlite.overrideAttrs (oldAttrs: {
+  inherit name version;
+
+  src = fetchFromGitHub {
+    owner = "CanonicalLtd";
+    repo = "sqlite";
+    rev = "version-${version}";
+    sha256 = "1jfzpdxwa2lc584ay20gmyd284r4fllps2iwgbi3fdbzcz6g6knd";
+  };
+
+  nativeBuildInputs = [ tcl ];
+
+  configureFlags = oldAttrs.configureFlags ++ [
+      "--enable-replication"
+      "--disable-amalgamation"
+      "--disable-tcl"
+  ];
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14f05bcbdc6f..d456666fe0d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13680,26 +13680,8 @@ in
 
   sqlite-jdbc = callPackage ../servers/sql/sqlite/jdbc { };
 
-  sqlite-replication = sqlite.overrideAttrs (oldAttrs: rec {
-    name = "sqlite-${version}";
-    version = "3.27.2+replication3";
-    src = pkgs.fetchFromGitHub {
-      owner = "CanonicalLtd";
-      repo = "sqlite";
-      rev = "version-${version}";
-      sha256 = "1aw1naa5y25ial251f74h039pgcz92p4b3994jvfzqpjlz06qwvw";
-    };
-    nativeBuildInputs = [ pkgs.tcl ];
-    configureFlags = oldAttrs.configureFlags ++ [
-      "--enable-replication"
-      "--disable-amalgamation"
-      "--disable-tcl"
-    ];
-    preConfigure = ''
-      echo "D 2019-03-09T15:45:46" > manifest
-      echo -n "8250984a368079bb1838d48d99f8c1a6282e00bc" > manifest.uuid
-    '';
-  });
+  sqlite-replication = callPackage ../development/libraries/sqlite-replication { };
+
   libco = callPackage ../development/libraries/libco { };
 
   raft = callPackage ../development/libraries/raft { };
