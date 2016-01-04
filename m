From: "Benjamin Staffin" <bstaffin@fitbit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Mon, 04 Jan 2016 00:57:02 +0000
Message-ID: <12123.patch.1d07abc8b3f6@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123/commits/1d07abc8b3f6d121c35779b945f4a9638064110b
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/letsencrypt/default.nix | 13 ++++++++-----
 pkgs/top-level/python-packages.nix       |  2 +-
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/letsencrypt/default.nix b/pkgs/tools/admin/letsencrypt/default.nix
index 2c74a677b913..eb0ee2f172ff 100644
--- a/pkgs/tools/admin/letsencrypt/default.nix
+++ b/pkgs/tools/admin/letsencrypt/default.nix
@@ -1,12 +1,14 @@
-{ stdenv, pythonPackages, fetchurl, dialog }:
+{ stdenv, pythonPackages, fetchFromGitHub, dialog }:
 
 pythonPackages.buildPythonPackage rec {
-  version = "0.1.0";
+  version = "0.1.1-corrected";
   name = "letsencrypt-${version}";
 
-  src = fetchurl {
-    url = "https://github.com/letsencrypt/letsencrypt/archive/v${version}.tar.gz";
-    sha256 = "056y5bsmpc4ya5xxals4ypzsm927j6n5kwby3bjc03sy3sscf6hw";
+  src = fetchFromGitHub {
+    owner = "letsencrypt";
+    repo = "letsencrypt";
+    rev = "v${version}";
+    sha256 = "1f94yg81vhcv42lxccwzcjjgiz2ik1al2hb456hpbmlsd9i99n81";
   };
 
   propagatedBuildInputs = with pythonPackages; [
@@ -17,6 +19,7 @@ pythonPackages.buildPythonPackage rec {
 
   patchPhase = ''
     substituteInPlace letsencrypt/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
+    substituteInPlace letsencrypt/le_util.py --replace "sw_vers" "/usr/bin/sw_vers"
   '';
 
   postInstall = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 061f2683dc7e..c9d91aee67fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -258,7 +258,7 @@ in modules // {
 
     buildInputs = with self; [ nose ];
 
-    sourceRoot = "letsencrypt-${version}/acme";
+    sourceRoot = "letsencrypt-v${version}-src/acme";
   };
 
   actdiag = buildPythonPackage rec {
