From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Build `ckati` instead of `kati`
Date: Sun, 28 May 2017 02:44:02 +0000
Message-ID: <26168.patch.b28eb8ac2bb3@nixpkgs.nixlore.dev>
In-Reply-To: <26168@nixpkgs.nixlore.dev>
References: <26168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26168/commits/b28eb8ac2bb3d62aef189bc26d0cf866afce89d7
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as suggested by @taktoa
---
 .../tools/build-managers/kati/default.nix     | 14 ++++++--------
 .../tools/build-managers/kati/version.patch   | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/kati/version.patch

diff --git a/pkgs/development/tools/build-managers/kati/default.nix b/pkgs/development/tools/build-managers/kati/default.nix
index bde4d49745eb..7b5dc2b79374 100644
--- a/pkgs/development/tools/build-managers/kati/default.nix
+++ b/pkgs/development/tools/build-managers/kati/default.nix
@@ -1,23 +1,21 @@
-{ stdenv, buildGoPackage, fetchgit }:
+{ fetchgit, stdenv }:
 
-buildGoPackage rec {
+stdenv.mkDerivation rec {
   name = "kati-unstable-${version}";
   version = "2017-05-23";
   rev = "2dde61e46ab789f18956ff3b7c257dd8eb97993f";
 
-  goPackagePath = "github.com/google/kati";
-
   src = fetchgit {
     inherit rev;
     url = "https://github.com/google/kati.git";
     sha256 = "1das1fvycra546lmh72cr5qpgblhbzqqy7gfywiijjgx160l75vq";
   };
 
-  patchPhase = ''
-    rm -r testcase
-  '';
+  patches = [ ./version.patch ];
 
-  goDeps = ./deps.nix;
+  installPhase = ''
+    install -D ckati $out/bin/ckati
+  '';
 
   meta = {
     description = "An experimental GNU make clone";
diff --git a/pkgs/development/tools/build-managers/kati/version.patch b/pkgs/development/tools/build-managers/kati/version.patch
new file mode 100644
index 000000000000..1821ac6bbb73
--- /dev/null
+++ b/pkgs/development/tools/build-managers/kati/version.patch
@@ -0,0 +1,19 @@
+diff --git a/Makefile.ckati b/Makefile.ckati
+index e4067bb..15518f3 100644
+--- a/Makefile.ckati
++++ b/Makefile.ckati
+@@ -102,14 +102,8 @@ $(KATI_CXX_TEST_EXES): $(KATI_BIN_PATH)/%: $(KATI_INTERMEDIATES_PATH)/%.o
+ 	$(KATI_LD) $^ -o $@ $(KATI_LIBS)
+ 
+ # Rule to generate version.cc
+-KATI_GIT_DIR := $(shell git -C $(KATI_SRC_PATH) rev-parse --show-toplevel)
+-ifneq ($(KATI_GIT_DIR),)
+-KATI_VERSION_DEPS := $(KATI_GIT_DIR)/.git/HEAD $(KATI_GIT_DIR)/.git/index
+-KATI_VERSION := $(shell git -C $(KATI_GIT_DIR) rev-parse HEAD)
+-else
+ KATI_VERSION_DEPS :=
+ KATI_VERSION := unknown
+-endif
+ $(KATI_INTERMEDIATES_PATH)/version.cc: $(KATI_VERSION_DEPS)
+ 	@mkdir -p $(dir $@)
+ 	echo '// +build ignore' > $@
