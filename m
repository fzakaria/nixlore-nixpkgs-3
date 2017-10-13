From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] electrum: excluded plugins into arguments
Date: Fri, 13 Oct 2017 12:43:22 +0000
Message-ID: <30387.patch.f50bb09efb43@nixpkgs.nixlore.dev>
In-Reply-To: <30387@nixpkgs.nixlore.dev>
References: <30387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30387/commits/f50bb09efb4321ba00016faad941cf35c47ea345
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 16 +++++-----------
 pkgs/top-level/all-packages.nix             |  4 +++-
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 0781617eb695..9241f74f41ff 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchurl, python2Packages }:
+{ stdenv, fetchurl, python2Packages,
+  withPlugins ? true,
+  plugins
+}:
 
 python2Packages.buildPythonApplication rec {
   name = "electrum-${version}";
@@ -22,16 +25,7 @@ python2Packages.buildPythonApplication rec {
     qrcode
     requests
     tlslite
-
-    # plugins
-    keepkey
-    trezor
-
-    # TODO plugins
-    # amodem
-    # btchip
-    # matplotlib
-  ];
+  ] ++ stdenv.lib.optional withPlugins plugins;
 
   preBuild = ''
     sed -i 's,usr_share = .*,usr_share = "'$out'/share",g' setup.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a53de95c827..dc5d7de51a9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14155,7 +14155,9 @@ with pkgs;
 
   electron-cash = callPackage ../applications/misc/electron-cash { };
 
-  electrum = callPackage ../applications/misc/electrum { };
+  electrum = callPackage ../applications/misc/electrum {
+    plugins = with python2Packages; [ keepkey trezor ];
+  };
 
   electrum-dash = callPackage ../applications/misc/electrum-dash { };
 
