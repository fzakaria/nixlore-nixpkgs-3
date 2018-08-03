From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hangups: init at 0.4.5
Date: Fri, 03 Aug 2018 21:17:59 +0000
Message-ID: <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425/commits/8c41349aaa41126287898ab2999e0b9510bc693a
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../instant-messengers/hangups/default.nix    | 53 +++++++++++++++++++
 .../python-modules/ReParser/default.nix       |  3 +-
 .../python-modules/readlike/default.nix       |  3 +-
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 65 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/hangups/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 604848387563..abcc066c7eb8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -356,6 +356,11 @@
     github = "astsmtl";
     name = "Alexander Tsamutali";
   };
+  aswan89 = {
+    email = "andrew@swanso.net";
+    github = "aswan89";
+    name = "Andrew Swanson";
+  };
   asymmetric = {
     email = "lorenzo@mailbox.org";
     github = "asymmetric";
diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
new file mode 100644
index 000000000000..8dda9e656517
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/hangups/default.nix
@@ -0,0 +1,53 @@
+{stdenv, python3, lib}:
+
+let 
+  python = python3.override {
+    packageOverrides = self: super: {
+      MechanicalSoup = super.MechanicalSoup.overridePythonAttrs(oldAttrs: rec {
+        version = "0.6.0";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "e2b950c11fc5414d246b3c82024272d7ba729ab1f90534fc65fc445a63b7434d";
+          extension = "zip";
+        };
+      });
+      ConfigArgParse = super.ConfigArgParse.overridePythonAttrs(oldAttrs: rec {
+        version = "0.11.0";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "6c8ae823f6844b055f2a3aa9b51f568ed3bd7e5be9fba63abcaf4bdd38a0ac89";
+        };
+      });
+    };
+  };
+in with python.pkgs; buildPythonApplication rec {
+  pname = "hangups";
+  version = "0.4.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7c3e24a429b1000985d2c51300162b9e04ab3c7150d477e5760c5e916d2db3d4";
+  };
+  
+  propagatedBuildInputs = 
+    [ urwid 
+      readlike 
+      async-timeout 
+      MechanicalSoup
+      aiohttp
+      appdirs
+      ReParser
+      protobuf3_1
+      ConfigArgParse
+    ];
+
+  # No tests included in Pypi package
+  doCheck = false;
+  
+  meta = {
+    description = "The first third-party instant messaging client for Google Hangouts";
+    homepage = https://github.com/tdryer/hangups; 
+    license = stdenv.lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aswan89 ];   
+  };
+}
diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
index f2865bbb19ca..25f3fd8cb675 100644
--- a/pkgs/development/python-modules/ReParser/default.nix
+++ b/pkgs/development/python-modules/ReParser/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, isPy3k}:
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k, lib}:
 
 buildPythonPackage rec {
   pname = "ReParser";
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Simple regex-based lexer/parser for inline markup";
     license = stdenv.lib.licenses.mit;
     homepage = https://github.com/xmikos/reparser;
+    maintainers = with lib.maintainers; [ aswan89 ];
   };
 }
diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
index 52a48ef442fc..70ca284408c6 100644
--- a/pkgs/development/python-modules/readlike/default.nix
+++ b/pkgs/development/python-modules/readlike/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, python }:
+{ stdenv, buildPythonPackage, fetchPypi, lib }:
 
 buildPythonPackage rec {
   pname = "readlike";
@@ -16,5 +16,6 @@ buildPythonPackage rec {
     description = "GNU Readline-like line editing module";
     license = stdenv.lib.licenses.mit;
     homepage = https://github.com/jangler/readlike;
+    maintainers = with lib.maintainers; [ aswan89 ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35f10c345f3a..fb085a9ff943 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16659,6 +16659,8 @@ with pkgs;
   hamster-time-tracker = callPackage ../applications/misc/hamster-time-tracker {
     inherit (gnome2) gnome_python;
   };
+  
+  hangups = callPackage ../applications/networking/instant-messengers/hangups { };
 
   hello = callPackage ../applications/misc/hello { };
   hello-unfree = callPackage ../applications/misc/hello-unfree { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eebe4d8175b0..9627be7571f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2216,7 +2216,7 @@ in {
   });
 
   elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
-  
+
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
   enzyme = callPackage ../development/python-modules/enzyme {};
