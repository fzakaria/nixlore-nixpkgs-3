From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move mitmproxy python dependencies to python3Packages
Date: Sun, 19 Jan 2020 22:05:25 +0000
Message-ID: <78052.patch.43477aa2a499@nixpkgs.nixlore.dev>
In-Reply-To: <78052@nixpkgs.nixlore.dev>
References: <78052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78052/commits/43477aa2a49900f69a72b7c3a62dc49a6eba2a38
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/publicsuffix2/default.nix        | 13 +++++++++++++
 pkgs/tools/networking/mitmproxy/default.nix         |  3 ---
 pkgs/tools/networking/mitmproxy/publicsuffix2.nix   | 13 -------------
 pkgs/tools/networking/mitmproxy/zstandard.nix       | 13 -------------
 pkgs/top-level/python-packages.nix                  |  2 ++
 5 files changed, 15 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/publicsuffix2/default.nix
 delete mode 100644 pkgs/tools/networking/mitmproxy/publicsuffix2.nix
 delete mode 100644 pkgs/tools/networking/mitmproxy/zstandard.nix

diff --git a/pkgs/development/python-modules/publicsuffix2/default.nix b/pkgs/development/python-modules/publicsuffix2/default.nix
new file mode 100644
index 000000000000..392630fae108
--- /dev/null
+++ b/pkgs/development/python-modules/publicsuffix2/default.nix
@@ -0,0 +1,13 @@
+{ stdenv, buildPythonPackage, fetchPypi, python3Packages }:
+
+buildPythonPackage rec {
+  pname = "publicsuffix2";
+  version = "2.20191221";
+
+  checkInputs = [ python3Packages.requests ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0yzysvfj1najr1mb4pcqrbmjir3xpb69rlffln95a3cdm8qwry00";
+  };
+}
diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
index f2f2e185a55b..be185dbd43c6 100644
--- a/pkgs/tools/networking/mitmproxy/default.nix
+++ b/pkgs/tools/networking/mitmproxy/default.nix
@@ -2,9 +2,6 @@
 
 with python3Packages;
 
-let publicsuffix2 = python3Packages.callPackage ./publicsuffix2.nix {};
-    zstandard = python3Packages.callPackage ./zstandard.nix {};
-in
 buildPythonPackage rec {
   pname = "mitmproxy";
   version = "5.0.1";
diff --git a/pkgs/tools/networking/mitmproxy/publicsuffix2.nix b/pkgs/tools/networking/mitmproxy/publicsuffix2.nix
deleted file mode 100644
index 392630fae108..000000000000
--- a/pkgs/tools/networking/mitmproxy/publicsuffix2.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, python3Packages }:
-
-buildPythonPackage rec {
-  pname = "publicsuffix2";
-  version = "2.20191221";
-
-  checkInputs = [ python3Packages.requests ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0yzysvfj1najr1mb4pcqrbmjir3xpb69rlffln95a3cdm8qwry00";
-  };
-}
diff --git a/pkgs/tools/networking/mitmproxy/zstandard.nix b/pkgs/tools/networking/mitmproxy/zstandard.nix
deleted file mode 100644
index 8f9e78a1ac7b..000000000000
--- a/pkgs/tools/networking/mitmproxy/zstandard.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, python3Packages }:
-
-buildPythonPackage rec {
-  pname = "zstandard";
-  version = "0.13.0";
-
-  checkInputs = [ python3Packages.hypothesis ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0q9msi00s93iqm8vzd839r7yc51gz54z90h5bckqyjdxa6vxijz5";
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad22e5dbcd16..b002d067c334 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5038,6 +5038,8 @@ in {
 
   publicsuffix = callPackage ../development/python-modules/publicsuffix {};
 
+  publicsuffix2 = callPackage ../development/python-modules/publicsuffix2 {};
+
   py = callPackage ../development/python-modules/py { };
 
   pyacoustid = callPackage ../development/python-modules/pyacoustid { };
