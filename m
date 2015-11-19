From: "Fabian Schmitthenner" <development@schmitthenner.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add a wrapper to gdb which adds gcc (or other paths) as safe path. This fixes #10427
Date: Thu, 19 Nov 2015 04:23:24 +0000
Message-ID: <11139.patch.b22fa3ffdc89@nixpkgs.nixlore.dev>
In-Reply-To: <11139@nixpkgs.nixlore.dev>
References: <11139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139/commits/b22fa3ffdc8935db657c536acc15dfa985f3309e
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/wrapper.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  6 ++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/misc/gdb/wrapper.nix

diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
new file mode 100644
index 000000000000..6d01f54106d4
--- /dev/null
+++ b/pkgs/development/tools/misc/gdb/wrapper.nix
@@ -0,0 +1,18 @@
+{ stdenv, lib, makeWrapper, buildEnv, gdbWithoutWrapper, safePaths}:
+
+let gdb = gdbWithoutWrapper; in
+stdenv.mkDerivation {
+  name = gdb.name;
+  buildInputs = [makeWrapper];
+  propagatedBuildInputs = [gdb];
+  propagatedUserEnvPkgs = [gdb];
+  phases = "installPhase fixupPhase";
+  installPhase = ''
+    mkdir -p $out/share/gdb/system-gdbinit
+    echo add-auto-load-safe-path ${lib.concatStringsSep ":" safePaths} > $out/share/gdb/system-gdbinit/safePaths.py
+    makeWrapper "${gdb}/bin/gdb" \
+      "$out/bin/gdb" \
+      --add-flags -x $out/share/gdb/system/gdbinit/safePaths.py
+    '';
+  meta = gdb.meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf2f907ebca..5594d3256b72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5897,13 +5897,15 @@ let
     ruby = ruby_2_0_0;
   };
 
-  gdb = callPackage ../development/tools/misc/gdb {
+  gdbWithoutWrapper = callPackage ../development/tools/misc/gdb {
     guile = null;
     hurd = gnu.hurdCross;
     inherit (gnu) mig;
   };
 
-  gdbGuile = lowPrio (gdb.override { inherit guile; });
+  gdb = callPackage ../development/tools/misc/gdb/wrapper.nix { safePaths = [ gcc ]; };
+
+  gdbGuile = lowPrio (gdb.override { gdbWithoutWrapper = gdbWithoutWrapper.override { inherit guile; }; });
 
   gdbCross = lowPrio (callPackage ../development/tools/misc/gdb {
     target = crossSystem;
