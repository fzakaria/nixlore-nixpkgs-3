From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sabnzbd: move sabyenc expression into sabnzbd
Date: Thu, 22 Feb 2018 14:15:56 +0000
Message-ID: <35336.patch.cf7b01d3b1cf@nixpkgs.nixlore.dev>
In-Reply-To: <35336@nixpkgs.nixlore.dev>
References: <35336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35336/commits/cf7b01d3b1cfe4b03f9022069af824ebe963e3d2
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sabyenc/default.nix        | 23 -------------------
 pkgs/servers/sabnzbd/default.nix              |  5 ++--
 pkgs/servers/sabnzbd/sabyenc.nix              | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 26 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sabyenc/default.nix
 create mode 100644 pkgs/servers/sabnzbd/sabyenc.nix

diff --git a/pkgs/development/python-modules/sabyenc/default.nix b/pkgs/development/python-modules/sabyenc/default.nix
deleted file mode 100644
index 292d04927c33..000000000000
--- a/pkgs/development/python-modules/sabyenc/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPy3k
-}:
-
-buildPythonPackage rec {
-  pname = "sabyenc";
-  version = "3.3.2";
-
-  disabled = isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "107gb8rzsk4ir0dcshvz1labammy8896v8byb7989x6pzapkikmj";
-  };
-
-  meta = {
-    homepage = https://github.com/sabnzbd/sabyenc;
-    description = "Python yEnc package optimized for use within SABnzbd";
-    license = lib.licenses.lgpl3;
-  };
-}
diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index a1e552cd9c38..4e0d44254a43 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -1,7 +1,8 @@
-{stdenv, fetchFromGitHub, python2, par2cmdline, unzip, unrar, p7zip, makeWrapper}:
+{stdenv, fetchFromGitHub, python2, par2cmdline, unzip, unrar, p7zip, makeWrapper, python2Packages}:
 
 let
-  pythonEnv = python2.withPackages(ps: with ps; [ cryptography cheetah yenc sabyenc ]);
+  sabyenc = python2Packages.callPackage ./sabyenc.nix {};
+  pythonEnv = python2.withPackages(ps: [ ps.cryptography ps.cheetah sabyenc ]);
   path = stdenv.lib.makeBinPath [ par2cmdline unrar unzip p7zip ];
 in stdenv.mkDerivation rec {
   version = "2.3.2";
diff --git a/pkgs/servers/sabnzbd/sabyenc.nix b/pkgs/servers/sabnzbd/sabyenc.nix
new file mode 100644
index 000000000000..292d04927c33
--- /dev/null
+++ b/pkgs/servers/sabnzbd/sabyenc.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "sabyenc";
+  version = "3.3.2";
+
+  disabled = isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "107gb8rzsk4ir0dcshvz1labammy8896v8byb7989x6pzapkikmj";
+  };
+
+  meta = {
+    homepage = https://github.com/sabnzbd/sabyenc;
+    description = "Python yEnc package optimized for use within SABnzbd";
+    license = lib.licenses.lgpl3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9acccedaa222..8c2317ffa0eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21807,8 +21807,6 @@ EOF
   pysigset = callPackage ../development/python-modules/pysigset { };
 
   us = callPackage ../development/python-modules/us { };
-
-  sabyenc = callPackage ../development/python-modules/sabyenc { };
 });
 
 in fix' (extends overrides packages)
