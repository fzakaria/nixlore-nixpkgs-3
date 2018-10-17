From: "Pavel Platto" <hinidu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Unity3D: more robust patchelf usage
Date: Wed, 17 Oct 2018 20:25:47 +0000
Message-ID: <48643.patch.b08c11526e3d@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643/commits/b08c11526e3dcb04f77a242ae5dbc3b1b83b8414
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unity3d/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/unity3d/default.nix b/pkgs/development/tools/unity3d/default.nix
index 04229a7a4c42..ac1f36c893d0 100644
--- a/pkgs/development/tools/unity3d/default.nix
+++ b/pkgs/development/tools/unity3d/default.nix
@@ -73,16 +73,9 @@ in stdenv.mkDerivation rec {
         # Save origin-relative parts of rpath.
         originRpath="$(patchelf --print-rpath "$1" | sed "s/:/\n/g" | grep "^\$ORIGIN" | paste -sd ":" - || echo "")"
         rpath="$originRpath:$rpath"
-        if [[ "$ftype" =~ LSB\ shared ]]; then
-          patchelf \
-            --set-rpath "$rpath" \
-            "$1"
-        elif [[ "$ftype" =~ LSB\ executable ]]; then
-          patchelf \
-            --set-rpath "$rpath" \
-            --interpreter "$intp" \
-            "$1"
-        fi
+
+        patchelf --set-rpath "$rpath" "$1"
+        patchelf --set-interpreter "$intp" "$1" 2> /dev/null || true
       fi
     }
 
