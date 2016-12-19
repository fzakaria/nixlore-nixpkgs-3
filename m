From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv setup: disallow references to the build directory
Date: Mon, 19 Dec 2016 21:47:28 +0000
Message-ID: <21287.patch.e01e5b814366@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287/commits/e01e5b814366483ebb7af36e997eec13ff4c7cd4
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original commit: https://github.com/NixOS/nixpkgs/pull/2281/commits/e52a6a2ba2688ced8e3be8bb933b35e7acd1006e
---
 pkgs/stdenv/generic/setup.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 154fdefd789c..cc6c89315bca 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -794,6 +794,16 @@ installCheckPhase() {
         $makeFlags "${makeFlagsArray[@]}" \
         $installCheckFlags "${installCheckFlagsArray[@]}" ${installCheckTarget:-installcheck}
 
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
 
