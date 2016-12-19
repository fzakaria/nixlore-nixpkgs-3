From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: scan all outputs for references to build directory
Date: Mon, 19 Dec 2016 21:47:29 +0000
Message-ID: <21287.patch.a75c2e091346@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287/commits/a75c2e0913460fd77b30620b6cb95dfc1ceeafcc
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index cc6c89315bca..0bf75c8614f3 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -794,15 +794,15 @@ installCheckPhase() {
         $makeFlags "${makeFlagsArray[@]}" \
         $installCheckFlags "${installCheckFlagsArray[@]}" ${installCheckTarget:-installcheck}
 
-
     if [ -z "$noErrorBuildTop" -a "$NIX_ENFORCE_PURITY" = "1" -a -n "$NIX_BUILD_TOP" ]; then
-        if grep -qr $NIX_BUILD_TOP $out; then
-            echo "ERROR: The following files include the build path: $NIX_BUILD_TOP"
-            echo "ERROR: Either fix the nix expression or set noErrorBuildTop"
-            grep -lr $NIX_BUILD_TOP $out
-            exit 1
-        fi
-    fi
+        for output in $outputs; do
+            if grep -qr $NIX_BUILD_TOP ${!output} ; then
+                echo "ERROR: found reference to build path $NIX_BUILD_TOP in the following files"
+                grep -lr $NIX_BUILD_TOP ${!output}
+                exit 1
+            fi
+        done
+    done
 
     runHook postInstallCheck
 }
