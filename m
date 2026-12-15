From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catboost: fix missing __u128 on aarch64-linux
Date: Tue, 15 Dec 2026 17:50:02 +0000
Message-ID: <602882.patch.a036fcf08f33@nixpkgs.nixlore.dev>
In-Reply-To: <602882@nixpkgs.nixlore.dev>
References: <602882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602882/commits/a036fcf08f336854badec8366d7fac4f216bc13e
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../catboost/fix-aarch64-linux-missing-u128.patch | 15 +++++++++++++++
 pkgs/by-name/ca/catboost/package.nix              |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/ca/catboost/fix-aarch64-linux-missing-u128.patch

diff --git a/pkgs/by-name/ca/catboost/fix-aarch64-linux-missing-u128.patch b/pkgs/by-name/ca/catboost/fix-aarch64-linux-missing-u128.patch
new file mode 100644
index 000000000000..f4199a06b447
--- /dev/null
+++ b/pkgs/by-name/ca/catboost/fix-aarch64-linux-missing-u128.patch
@@ -0,0 +1,15 @@
+diff --git a/contrib/libs/linux-headers/linux/types.h b/contrib/libs/linux-headers/linux/types.h
+index fc3a551699..251874108e 100644
+--- a/contrib/libs/linux-headers/linux/types.h
++++ b/contrib/libs/linux-headers/linux/types.h
+@@ -9,8 +9,8 @@
+ #include <linux/posix_types.h>
+ 
+ #ifdef __SIZEOF_INT128__
+-// typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
+-// typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
+ #endif
+ 
+ /*
diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index a562abe4d1dd..e5c50e8181aa 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-z68vflYgO3cWeOkb417Gyco1Fqb98ulyRgI+OS+B4is=";
   };
 
+  patches = [
+    ./fix-aarch64-linux-missing-u128.patch
+  ];
+
   postPatch = ''
     substituteInPlace cmake/common.cmake \
       --replace-fail  "\''${RAGEL_BIN}" "${ragel}/bin/ragel" \
