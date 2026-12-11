From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] python3Packages.boost: build only boost::python
Date: Fri, 11 Dec 2026 15:23:21 +0000
Message-ID: <600851.patch.d24352c00dea@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/d24352c00dea6a3fd79a8e8dda31ad50245c7983
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152321.RRCPSt2OoKyUv4SifpsOsx5h3E14g2SwquI0LgfeCUg@z>

This save resources, but also fix issues when both
pkgs.boost and python3Packages.boost are used,
and the 2 eg. libboost_serialization.so conflict with each other
depending on the link order of the different dependencies.
---
 pkgs/development/libraries/boost/generic.nix | 1 +
 pkgs/top-level/python-packages.nix           | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 62d74b3c5665..e30de9b7fa73 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -148,6 +148,7 @@ let
     ++ lib.optional (link != "static") "runtime-link=${runtime-link}"
     ++ lib.optional (variant == "release") "debug-symbols=off"
     ++ lib.optional (toolset != null) "toolset=${toolset}"
+    ++ lib.optional enablePython "--with-python" # this disable the build of other boost libs
     ++ lib.optional (!enablePython) "--without-python"
     ++ lib.optional needUserConfig "--user-config=user-config.jam"
     ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..28fda80964d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2670,7 +2670,6 @@ self: super: with self; {
   booleanoperations = callPackage ../development/python-modules/booleanoperations { };
 
   # Build boost for this specific Python version
-  # TODO: use separate output for libboost_python.so
   boost = toPythonModule (
     pkgs.boost.override {
       inherit (self) python numpy;
