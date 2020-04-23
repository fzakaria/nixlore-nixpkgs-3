From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] adopt review suggestion
Date: Thu, 23 Apr 2020 00:09:15 +0000
Message-ID: <85827.patch.772dacf402a4@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/772dacf402a44a0dee90d4e7a14fd9cd800eac4f
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/resholve/resholve.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index 19108af72495..28e1bf67bc83 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -59,10 +59,11 @@ python27Packages.buildPythonApplication {
   checkInputs = [ bats ];
   RESHOLVE_PATH = "${stdenv.lib.makeBinPath resolveTimeDeps}";
 
-  # explicit interpreter for test suite; maybe some better way...
-  INTERP = "${bash}/bin/bash";
+  
   checkPhase = ''
-    PATH=$out/bin:$PATH
+    # explicit interpreter for test suite
+    export INTERP="${bash}/bin/bash";
+    export PATH=$out/bin:$PATH
     patchShebangs .
     ./test.sh
   '';
