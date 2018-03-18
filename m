From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] json_c test working
Date: Sun, 18 Mar 2018 01:31:19 +0000
Message-ID: <37291.patch.2b51cc49ee42@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291/commits/2b51cc49ee42824ce761c7b8a4eeabfab82b4518
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 48 +++++++++++---------------
 1 file changed, 21 insertions(+), 27 deletions(-)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index b1cd2955cdf4..bfc97919994e 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -17,36 +17,30 @@ rec {
         emconfigure ./configure --prefix=$out 
       '';
       checkPhase = ''
-        # FIXME write a test
-      '';
-      #checkPhase = ''
-      #  echo "================= testing json_c using node ================="
-
-      #  echo "Compiling a custom test"
-      #  set -x
-      #  ls -lathr 
-      #  emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 tests/test1.c \
-      #    `pkg-config zlib --cflags` \
-      #    `pkg-config zlib --libs` \
-      #    -I .
-      #    -L .libs/
-      #    -ljson_c
-      #    -o ./test1.js
+        echo "================= testing json_c using node ================="
 
-      #  echo "Using node to execute the test which basically outputs an error on stderr which we grep for" 
-      #  ${pkgs.nodejs}/bin/node ./test1.js 
+        echo "Compiling a custom test"
+        set -x
+        emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 tests/test1.c \
+          `pkg-config zlib --cflags` \
+          `pkg-config zlib --libs` \
+          -I . \
+          .libs/libjson-c.so \
+          -ljson-c \
+          -o ./test1.js
 
-      #  exit 1
+        echo "Using node to execute the test which basically outputs an error on stderr which we grep for" 
+        ${pkgs.nodejs}/bin/node ./test1.js 
 
-      #  set +x
-      #  if [ $? -ne 0 ]; then
-      #    echo "xmllint unit test failed, please fix this package"
-      #    exit 1;
-      #  else
-      #    echo "since there is no stupid text containing 'foo xml:id' it seems to work! very good."
-      #  fi
-      #  echo "================= /testing xmllint using node ================="
-      #'';
+        set +x
+        if [ $? -ne 0 ]; then
+          echo "test1.js execution failed -> unit test failed, please fix"
+          exit 1;
+        else
+          echo "test1.js execution seems to work! very good."
+        fi
+        echo "================= /testing json_c using node ================="
+      '';
     });
   
   libxml2 = (pkgs.libxml2.override {
