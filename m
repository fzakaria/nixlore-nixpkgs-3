From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fixed build cores, now to fix building
Date: Sat, 26 Nov 2016 09:39:32 +0000
Message-ID: <20727.patch.0920efdf3ece@nixpkgs.nixlore.dev>
In-Reply-To: <20727@nixpkgs.nixlore.dev>
References: <20727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20727/commits/0920efdf3ece422dcfcdcbd1f13491a9c2e91d5f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 92955a8402f0..4a9f71c62896 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -48,10 +48,8 @@ in
     preBuild = optionalString stdenv.isDarwin ''
       sed -i -e "s|tr1/type_traits|type_traits|g" \
       -e "s|std::tr1|std|" src/util.h
-    '' + ''
-      make -j${nix.buildCores} -l${nix.buildCores} -C $out mksnapshot
-      paxmark m $out/bin/mksnapshot
-    '';
+    '' + " make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES SHELL=$SHELL $makeFlags $buildFlags -C $out mksnapshot
+      paxmark m $out/bin/mksnapshot";
 
     prePatch = ''
       patchShebangs .
