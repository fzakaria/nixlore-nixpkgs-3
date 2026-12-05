From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] busybox: fix build on e2k
Date: Sat, 05 Dec 2026 09:45:03 +0000
Message-ID: <597868.patch.ca0f06b25307@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/ca0f06b25307b12f22023bdc213e14aaaebaf24c
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094503.bRkb3Z3bN1qoJMJVLALjFuZGZCn9MthLhSq8zXF2zUA@z>

---
 pkgs/by-name/bu/busybox/package.nix              |  3 ++-
 pkgs/by-name/bu/busybox/remove-x86-hwaccel.patch | 16 ++++++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bu/busybox/remove-x86-hwaccel.patch

diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
index a5afbcb92b2c..4f1fa6403325 100644
--- a/pkgs/by-name/bu/busybox/package.nix
+++ b/pkgs/by-name/bu/busybox/package.nix
@@ -133,7 +133,8 @@ stdenv'.mkDerivation (finalAttrs: {
       hash = "sha256-BNAF25DpkxjJpu2nA0chOwPuadPzVUcaoAJMLRQCUik=";
     })
   ]
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch;
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch
+  ++ lib.optional stdenv.hostPlatform.isElbrus ./remove-x86-hwaccel.patch;
 
   separateDebugInfo = true;
 
diff --git a/pkgs/by-name/bu/busybox/remove-x86-hwaccel.patch b/pkgs/by-name/bu/busybox/remove-x86-hwaccel.patch
new file mode 100644
index 000000000000..87ba21199c33
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/remove-x86-hwaccel.patch
@@ -0,0 +1,16 @@
+diff --git a/libbb/Kbuild.src b/libbb/Kbuild.src
+index cb8d2c2..26a05bb 100644
+--- a/libbb/Kbuild.src
++++ b/libbb/Kbuild.src
+@@ -57,11 +57,6 @@ lib-y += login.o
+ lib-y += make_directory.o
+ lib-y += makedev.o
+ lib-y += hash_md5_sha.o
+-lib-y += hash_sha1_x86-64.o
+-lib-y += hash_sha1_hwaccel_x86-64.o
+-lib-y += hash_sha1_hwaccel_x86-32.o
+-lib-y += hash_sha256_hwaccel_x86-64.o
+-lib-y += hash_sha256_hwaccel_x86-32.o
+ # Alternative (disabled) MD5 implementation
+ #lib-y += hash_md5prime.o
+ lib-y += messages.o
