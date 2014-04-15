From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] Barf on finding the build directory in build artifacts.
Date: Tue, 15 Apr 2014 14:02:45 +0000
Message-ID: <2281.patch.e52a6a2ba268@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/e52a6a2ba2688ced8e3be8bb933b35e7acd1006e
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 0e7bfd656de7..c35398d8f089 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -859,6 +859,16 @@ installCheckPhase() {
         $makeFlags "${makeFlagsArray[@]}" \
         $installCheckFlags "${installCheckFlagsArray[@]}" ${installCheckTarget:-installcheck}'
 
+
+    if [ -z "$noErrorBuildTop" -a "$NIX_ENFORCE_PURITY" = "1" -a -n "$NIX_BUILD_TOP" ]; then
+        if grep -qr $NIX_BUILD_TOP $out; then
+            echo "ERROR: The following files include the build path: $NIX_BUILD_TOP"
+            echo "ERROR: Either fix the nix expression or set noErrorBuildTop"
+            grep -lr $NIX_BUILD_TOP $out
+            exit 1
+        fi
+    fi
+
     runHook postInstallCheck
 }
 
