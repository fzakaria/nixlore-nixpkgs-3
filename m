From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenvAdapters.{useMoldLinker,useWildLinker}: evaluate lazily
Date: Mon, 14 Dec 2026 19:51:22 +0000
Message-ID: <602450.patch.1fe74e174889@nixpkgs.nixlore.dev>
In-Reply-To: <602450@nixpkgs.nixlore.dev>
References: <602450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602450/commits/1fe74e174889e73a978f3212d3d1f067232a1a35
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 94 +++++++++++++++++++---------------------
 1 file changed, 45 insertions(+), 49 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 0d18c476ee91..3e315ec23b85 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -323,63 +323,59 @@ rec {
     if stdenv.targetPlatform.isDarwin then
       throw "Mold can't be used to emit Mach-O (Darwin) binaries"
     else
-      let
-        bintools = stdenv.cc.bintools.override {
-          extraBuildCommands = ''
-            pushd $out/bin
-            ln -s ${pkgs.buildPackages.mold}/bin/${stdenv.cc.bintools.targetPrefix}ld.mold ${stdenv.cc.bintools.targetPrefix}ld.mold
-          '' # Pre-generated configure scripts call the linker binary without the target prefix when cross compiling.
-          + lib.optionalString (stdenv.cc.bintools.targetPrefix != "") ''
-            ln -s ${stdenv.cc.bintools.targetPrefix}ld.mold ld.mold
-          ''
-          + ''
-            popd
-          '';
+      stdenv.override (old: {
+        allowedRequisites = null;
+        cc = stdenv.cc.override {
+          bintools = stdenv.cc.bintools.override {
+            extraBuildCommands = ''
+              pushd $out/bin
+              ln -s ${pkgs.buildPackages.mold}/bin/${stdenv.cc.bintools.targetPrefix}ld.mold ${stdenv.cc.bintools.targetPrefix}ld.mold
+            '' # Pre-generated configure scripts call the linker binary without the target prefix when cross compiling.
+            + lib.optionalString (stdenv.cc.bintools.targetPrefix != "") ''
+              ln -s ${stdenv.cc.bintools.targetPrefix}ld.mold ld.mold
+            ''
+            + ''
+              popd
+            '';
+          };
         };
-      in
-      stdenv.override (
-        old:
-        {
-          allowedRequisites = null;
-          cc = stdenv.cc.override { inherit bintools; };
-        }
-        // lib.optionalAttrs (stdenv.cc.isClang || stdenv.cc.isGNU) {
-          mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
-            env = (args.env or { }) // {
-              NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-            };
-          });
-        }
-      );
+
+        mkDerivationFromStdenv =
+          if stdenv.cc.isClang || stdenv.cc.isGNU then
+            extendMkDerivationArgs old (args: {
+              env = (args.env or { }) // {
+                NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+              };
+            })
+          else
+            old.mkDerivationFromStdenv or defaultMkDerivationFromStdenv;
+      });
 
   useWildLinker =
     stdenv:
     if !stdenv.targetPlatform.isLinux then
       throw "Wild only supports building Linux ELF files from Linux hosts."
     else
-      stdenv.override (
-        prev:
-        {
-          allowedRequisites = null;
-          cc = prev.cc.override {
-            bintools = prev.cc.bintools.override {
-              extraBuildCommands = ''
-                ln -fs ${pkgs.buildPackages.wild}/bin/* "$out/bin"
-              '';
-            };
+      stdenv.override (prev: {
+        allowedRequisites = null;
+        cc = prev.cc.override {
+          bintools = prev.cc.bintools.override {
+            extraBuildCommands = ''
+              ln -fs ${pkgs.buildPackages.wild}/bin/* "$out/bin"
+            '';
           };
-        }
-        //
-          lib.optionalAttrs
-            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "16"))
-            {
-              mkDerivationFromStdenv = extendMkDerivationArgs prev (args: {
-                env = (args.env or { }) // {
-                  NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=wild";
-                };
-              });
-            }
-      );
+        };
+
+        mkDerivationFromStdenv =
+          if stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "16") then
+            extendMkDerivationArgs prev (args: {
+              env = (args.env or { }) // {
+                NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=wild";
+              };
+            })
+          else
+            prev.mkDerivationFromStdenv or defaultMkDerivationFromStdenv;
+      });
 
   /*
     Modify a stdenv so that it builds binaries optimized specifically
