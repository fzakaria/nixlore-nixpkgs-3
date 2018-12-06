From: "Benjamin Hipple" <no-reply@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heaptrack: wrap GUI for QT plugins
Date: Thu, 06 Dec 2018 00:35:25 +0000
Message-ID: <51597.patch.3047b3991d27@nixpkgs.nixlore.dev>
In-Reply-To: <51597@nixpkgs.nixlore.dev>
References: <51597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51597/commits/3047b3991d2754f4a94bb005e717a81611481cd2
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `heaptrack_gui` program requires QT plugins. This works if it's included in
a full install, since QT will search the users' `$PATH` for plugins; however it
immediately crashes if run in a pure environment.

This wraps the program to find the given `qtbase` plugins directory without
requiring an impure installation.

Related: https://github.com/NixOS/nixpkgs/issues/9680
---
 pkgs/development/tools/profiling/heaptrack/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/heaptrack/default.nix b/pkgs/development/tools/profiling/heaptrack/default.nix
index 5ff0d2ca2b1e..2c5f951c7f9a 100644
--- a/pkgs/development/tools/profiling/heaptrack/default.nix
+++ b/pkgs/development/tools/profiling/heaptrack/default.nix
@@ -1,6 +1,6 @@
 {
   stdenv, fetchFromGitHub, cmake, extra-cmake-modules,
-  zlib, boost, libunwind, elfutils, sparsehash,
+  zlib, boost, libunwind, elfutils, sparsehash, makeWrapper,
   qtbase, kio, kitemmodels, threadweaver, kconfigwidgets, kcoreaddons, kdiagram
 }:
 
@@ -17,10 +17,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake extra-cmake-modules ];
   buildInputs = [
-    zlib boost libunwind elfutils sparsehash
+    zlib boost libunwind elfutils sparsehash makeWrapper
     qtbase kio kitemmodels threadweaver kconfigwidgets kcoreaddons kdiagram
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/heaptrack_gui --set QT_PLUGIN_PATH ${qtbase}/${qtbase.qtPluginPrefix}
+  '';
+
   meta = with stdenv.lib; {
     description = "Heap memory profiler for Linux";
     homepage = https://github.com/KDE/heaptrack;
