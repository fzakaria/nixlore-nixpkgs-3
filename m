From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: increase parallelism on aarch64
Date: Thu, 23 Jan 2020 06:00:20 +0000
Message-ID: <78347.patch.9f270b37946f@nixpkgs.nixlore.dev>
In-Reply-To: <78347@nixpkgs.nixlore.dev>
References: <78347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78347/commits/9f270b37946f8cf181370bdbe12c45f1978123a0
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 31e699161968..8cb309aaa356 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -278,14 +278,24 @@ let
     '';
 
     buildPhase = let
-      # Build paralelism: on Hydra the build was frequently running into memory
-      # exhaustion, and even other users might be running into similar issues.
-      # -j is halved to avoid memory problems, and -l is slightly increased
-      # so that the build gets slight preference before others
-      # (it will often be on "critical path" and at risk of timing out)
+      coresExpr =
+        if stdenv.isAarch64 then
+          # The hydra aarch64 builders have a lot of memory (typically 128gb) and
+          # optimize for parallelism for many builds with each build using few
+          # cores. Halving the number of cores will cause build timeouts, even with
+          # the 2 day limit.
+          "-j$NIX_BUILD_CORES -l$NIX_BUILD_CORES"
+        else
+          # Build paralelism: on Hydra the build was frequently running into memory
+          # exhaustion, and even other users might be running into similar issues.
+          # -j is halved to avoid memory problems, and -l is slightly increased
+          # so that the build gets slight preference before others
+          # (it will often be on "critical path" and at risk of timing out)
+          "-j$(( ($NIX_BUILD_CORES+1) / 2 )) -l$(( $NIX_BUILD_CORES+1 ))";
+
       buildCommand = target: ''
         ninja -C "${buildPath}"  \
-          -j$(( ($NIX_BUILD_CORES+1) / 2 )) -l$(( $NIX_BUILD_CORES+1 )) \
+          ${coresExpr} \
           "${target}"
         (
           source chrome/installer/linux/common/installer.include
