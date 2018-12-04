From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Tue, 04 Dec 2018 14:41:03 +0000
Message-ID: <51510.patch.ae42b889a4d5@nixpkgs.nixlore.dev>
In-Reply-To: <51510@nixpkgs.nixlore.dev>
References: <51510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51510/commits/ae42b889a4d5f2d1ec33e5b282eb7b2c821ed9c7
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/2281/commits/3dba999c62011e64222e593f835f63ebd3f0f47e.
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 8003fe1d8f38..66c188644580 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -137,6 +137,15 @@ source @out@/nix-support/add-hardening.sh
 extraAfter=($NIX_@infixSalt@_CFLAGS_COMPILE)
 extraBefore=(${hardeningCFlags[@]+"${hardeningCFlags[@]}"})
 
+# When enforcing purity, pretend gcc can't find the current date and
+# time
+if [[ "${NIX_ENFORCE_PURITY:-}" = 1 ]]; then
+    extraAfter=(-D__DATE__=\"???-??-????\"
+        -D__TIME__=\"??:??:??\"
+        -Wno-builtin-macro-redefined
+	"${extraAfter[@]}")
+fi
+
 if [ "$dontLink" != 1 ]; then
 
     # Add the flags that should only be passed to the compiler when
