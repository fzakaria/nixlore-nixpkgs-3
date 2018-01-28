From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.discordpy: Use websockets==3.4
Date: Sun, 28 Jan 2018 13:31:38 +0000
Message-ID: <34353.patch.ec7c21c77505@nixpkgs.nixlore.dev>
In-Reply-To: <34353@nixpkgs.nixlore.dev>
References: <34353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34353/commits/ec7c21c775058ce75452e2fdccdb72a163dfadd2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discord.py only works with websockets<4
See Rapptz/discord.py#973
---
 .../python-modules/discordpy/default.nix      | 27 +++++++++++--------
 .../python-modules/websockets/default.nix     | 10 +++----
 2 files changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index e11ee54f1a6f..e820d7e45fca 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -1,22 +1,27 @@
 { lib
-, fetchurl
-, buildPythonPackage
-, pythonOlder
+, python
 , withVoice ? true, libopus
-, asyncio
-, aiohttp
-, websockets
-, pynacl
 }:
 
 let
+  py = python.override {
+    packageOverrides = self: super: {
+      websockets = super.websockets.overridePythonAttrs (oldAttrs: rec {
+        version = "3.4";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "1idwcdxd36q7ks5w1yjgg15d2sw81kg2lvk4dx60l06h3psvkra3";
+        };
+      });
+    };
+  };
+
+in with py.pkgs; buildPythonPackage rec {
   pname = "discord.py";
   version = "0.16.12";
-in buildPythonPackage rec {
-  name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "17fb8814100fbaf7a79468baa432184db6cef3bbea4ad194fe297c7407d50108";
   };
 
diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index f24f10675f80..ad9a76c904c3 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -1,17 +1,15 @@
 { lib
-, fetchurl
+, fetchPypi
 , buildPythonPackage
 , pythonOlder
 }:
 
-let
+buildPythonPackage rec {
   pname = "websockets";
   version = "4.0.1";
-in buildPythonPackage rec {
-  name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "da4d4fbe059b0453e726d6d993760065d69b823a27efc3040402a6fcfe6a1ed9";
   };
 
