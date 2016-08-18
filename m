From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add cmakeBuildType and dontAddCmakeBuildType variables to be able to make Debug builds.
Date: Thu, 18 Aug 2016 19:08:07 +0000
Message-ID: <17828.patch.48a4d6d7e7cd@nixpkgs.nixlore.dev>
In-Reply-To: <17828@nixpkgs.nixlore.dev>
References: <17828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17828/commits/48a4d6d7e7cd780b5678a030f0a383becb249b20
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/setup-hook.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index eaabb37f4987..8a8e9a9ab939 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -49,7 +49,13 @@ cmakeConfigurePhase() {
 
     # Avoid cmake resetting the rpath of binaries, on make install
     # And build always Release, to ensure optimisation flags
-    cmakeFlags="-DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON $cmakeFlags"
+    cmakeFlags="-DCMAKE_SKIP_BUILD_RPATH=ON $cmakeFlags"
+
+    if [ -n "$cmakeBuildType" ]; then
+        cmakeFlags="-DCMAKE_BUILD_TYPE=$cmakeBuildType $cmakeFlags"
+    elif [ -z "dontAddBuildType" ]; then
+        cmakeFlags="-DCMAKE_BUILD_TYPE=Release $cmakeFlags"
+    fi
 
     echo "cmake flags: $cmakeFlags ${cmakeFlagsArray[@]}"
 
