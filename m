From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ragel*: fix manual builds
Date: Fri, 04 Dec 2026 18:33:21 +0000
Message-ID: <597600.patch.abe3b131ee84@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/abe3b131ee84d27f7f2883d13bc391df73619e28
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/ragel/default.nix           | 82 ++++++++++++-------
 1 file changed, 51 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index 7cf69b122e58..e81da88ee405 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -4,7 +4,8 @@
   fetchurl,
   fig2dev,
   texliveSmall,
-  ghostscript,
+  asciidoc,
+  imagemagick,
   colm,
   build-manual ? false,
 }:
@@ -17,46 +18,65 @@ let
       broken ? false,
       license,
     }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "ragel";
-      inherit version;
+    stdenv.mkDerivation (
+      finalAttrs:
+      let
+        build-manual-v6 = build-manual && lib.versions.major finalAttrs.version == "6";
+        build-manual-v7 = build-manual && lib.versions.major finalAttrs.version == "7";
+      in
+      {
+        pname = "ragel";
+        inherit version;
 
-      src = fetchurl {
-        url = "https://www.colm.net/files/ragel/ragel-${finalAttrs.version}.tar.gz";
-        inherit hash;
-      };
+        src = fetchurl {
+          url = "https://www.colm.net/files/ragel/ragel-${finalAttrs.version}.tar.gz";
+          inherit hash;
+        };
 
-      nativeBuildInputs = lib.optionals build-manual [
-        fig2dev
-        ghostscript
-        texliveSmall
-      ];
+        nativeBuildInputs =
+          lib.optionals build-manual [
+            fig2dev
+          ]
+          ++ lib.optionals build-manual-v6 [
+            (texliveSmall.withPackages (ps: [ ps.comment ]))
+          ]
+          ++ lib.optionals build-manual-v7 [
+            texliveSmall
+            asciidoc
+            imagemagick
+          ];
 
-      strictDeps = true;
+        strictDeps = true;
 
-      preConfigure = lib.optionalString build-manual ''
-        sed -i "s/build_manual=no/build_manual=yes/g" DIST
-      '';
+        preBuild = lib.optionalString build-manual-v6 ''
+          export HOME=$(mktemp -d)
+        '';
 
-      configureFlags = [ "--with-colm=${colm}" ];
+        configureFlags = [
+          "--with-colm=${colm}" # only handled by v7
+        ]
+        ++ lib.optionals build-manual [
+          "--enable-manual"
+        ];
 
-      env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu++98";
+        env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu++98";
 
-      doCheck = true;
+        doCheck = true;
 
-      enableParallelBuilding = true;
+        enableParallelBuilding = true;
 
-      __structuredAttrs = true;
+        __structuredAttrs = true;
 
-      meta = {
-        homepage = "https://www.colm.net/open-source/ragel/";
-        description = "State machine compiler";
-        mainProgram = "ragel";
-        inherit broken license;
-        platforms = lib.platforms.unix;
-        maintainers = with lib.maintainers; [ pSub ];
-      };
-    });
+        meta = {
+          homepage = "https://www.colm.net/open-source/ragel/";
+          description = "State machine compiler";
+          mainProgram = "ragel";
+          inherit broken license;
+          platforms = lib.platforms.unix;
+          maintainers = with lib.maintainers; [ pSub ];
+        };
+      }
+    );
 
 in
 
