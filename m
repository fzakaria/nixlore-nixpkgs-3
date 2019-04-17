From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/5]_make-derivation:_don=E2=80=99t_check_hardening_for_?= =?utf-8?q?each_derivation?=
Date: Wed, 17 Apr 2019 03:23:42 +0000
Message-ID: <59756.patch.011d5fda8654@nixpkgs.nixlore.dev>
In-Reply-To: <59756@nixpkgs.nixlore.dev>
References: <59756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59756/commits/011d5fda8654dec8bcc1901890d5b84e239047ad
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This check could be expensive as it needs to perform each time before
the derivation can be evaluated.
---
 pkgs/stdenv/generic/make-derivation.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 971556576f08..4e6b6bb5876b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -113,15 +113,6 @@ in rec {
         else lib.subtractLists hardeningDisable (defaultHardeningFlags ++ hardeningEnable);
       # hardeningDisable additionally supports "all".
       erroneousHardeningFlags = lib.subtractLists supportedHardeningFlags (hardeningEnable ++ lib.remove "all" hardeningDisable);
-    in if builtins.length erroneousHardeningFlags != 0
-    then abort ("mkDerivation was called with unsupported hardening flags: " + lib.generators.toPretty {} {
-      inherit erroneousHardeningFlags hardeningDisable hardeningEnable supportedHardeningFlags;
-    })
-    else let
-      doCheck = doCheck';
-      doInstallCheck = doInstallCheck';
-
-      outputs = outputs';
 
       references = nativeBuildInputs ++ buildInputs
                 ++ propagatedNativeBuildInputs ++ propagatedBuildInputs;
@@ -132,7 +123,7 @@ in rec {
           (map (drv: drv.nativeDrv or drv) nativeBuildInputs
              ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
              ++ lib.optional stdenv.hostPlatform.isWindows ../../build-support/setup-hooks/win-dll-link.sh
-             ++ lib.optionals doCheck checkInputs
+             ++ lib.optionals doCheck' checkInputs
              ++ lib.optionals doInstallCheck' installCheckInputs)
           (map (drv: drv.__spliced.buildTarget or drv) depsBuildTarget)
         ]
@@ -235,9 +226,9 @@ in rec {
             ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
             ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
 
-          inherit doCheck doInstallCheck;
-
-          inherit outputs;
+          doCheck = doCheck';
+          doInstallCheck = doInstallCheck';
+          outputs = outputs';
         } // lib.optionalAttrs isCross {
           cmakeFlags =
             (/**/ if lib.isString cmakeFlags then [cmakeFlags]
@@ -289,8 +280,8 @@ in rec {
           #   unless they are comfortable with this default.
           outputsToInstall =
             let
-              hasOutput = out: builtins.elem out outputs;
-            in [( lib.findFirst hasOutput null (["bin" "out"] ++ outputs) )]
+              hasOutput = out: builtins.elem out outputs';
+            in [( lib.findFirst hasOutput null (["bin" "out"] ++ outputs') )]
               ++ lib.optional (hasOutput "man") "man";
         }
         // attrs.meta or {}
