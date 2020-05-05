From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulauncher: 5.7.3 -> 5.7.5
Date: Tue, 05 May 2020 20:49:09 +0000
Message-ID: <86995.patch.78e2e5b40da4@nixpkgs.nixlore.dev>
In-Reply-To: <86995@nixpkgs.nixlore.dev>
References: <86995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86995/commits/78e2e5b40da401eb0c868d112a265f7d2c48afc3
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ulauncher/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
index 34ca82b8d04c..264971d57eef 100644
--- a/pkgs/applications/misc/ulauncher/default.nix
+++ b/pkgs/applications/misc/ulauncher/default.nix
@@ -19,13 +19,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ulauncher";
-  version = "5.7.3";
+  version = "5.7.5";
 
   disabled = python3Packages.isPy27;
 
   src = fetchurl {
     url = "https://github.com/Ulauncher/Ulauncher/releases/download/${version}/ulauncher_${version}.tar.gz";
-    sha256 = "0wq2zsq3496fjfg89q01dsm7sb7kv92sycvqm6ad8z1z2kpisrbh";
+    sha256 = "0xzxyd6qk9v0plh18pgyfrizryklmwi8h3bbvllf5azbqgma29xi";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -99,8 +99,11 @@ python3Packages.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  # explanation of $GDK_PIXBUF_MODULE_FILE
+  # https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-332327760
   preFixup = ''
     gappsWrapperArgs+=(--prefix PATH : "${stdenv.lib.makeBinPath [ wmctrl ]}")
+    gappsWrapperArgs+=(--prefix GDK_PIXBUF_MODULE_FILE : "$(echo ${librsvg.out}/lib/gdk-pixbuf-2.0/*/loaders.cache)")
   '';
 
   meta = with stdenv.lib; {
