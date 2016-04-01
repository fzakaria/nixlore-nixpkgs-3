From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cc-wrapper: don't allow undefined symbols in shared libraries by default
Date: Fri, 01 Apr 2016 22:06:06 +0000
Message-ID: <14379.patch.a40d5e769238@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379/commits/a40d5e769238802e998e37ed4f7a2edc13e54ba0
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/ld-wrapper.sh | 6 ++++++
 pkgs/stdenv/linux/default.nix               | 1 +
 pkgs/stdenv/native/default.nix              | 1 +
 pkgs/stdenv/nix/default.nix                 | 1 +
 4 files changed, 9 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
index 449a86459045..3f91650047a3 100644
--- a/pkgs/build-support/cc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
@@ -166,6 +166,12 @@ if [ "$NIX_SET_BUILD_ID" = 1 ]; then
 fi
 
 
+# Don't allow undefined symbols in shared libraries.
+if [ "$NIX_ENFORCE_NO_SHLIB_UNDEFINED" = 1 ]; then
+    extra+=(--no-allow-shlib-undefined)
+fi
+
+
 # Optionally print debug info.
 if [ -n "$NIX_DEBUG" ]; then
   echo "original flags to @prog@:" >&2
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index f0b6ce7c9f3d..0436c00790bc 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -24,6 +24,7 @@ rec {
     ''
       export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
       export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+      export NIX_ENFORCE_NO_SHLIB_UNDEFINED="''${NIX_ENFORCE_NO_SHLIB_UNDEFINED-1}"
       ${if system == "x86_64-linux" then "NIX_LIB64_IN_SELF_RPATH=1" else ""}
       ${if system == "mips64el-linux" then "NIX_LIB32_IN_SELF_RPATH=1" else ""}
     '';
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 291ef5a5079f..c584592e9297 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -17,6 +17,7 @@ rec {
     # libraries outside the Nix store (like the C library).
     export NIX_ENFORCE_PURITY=
     export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+    export NIX_ENFORCE_NO_SHLIB_UNDEFINED="''${NIX_ENFORCE_NO_SHLIB_UNDEFINED-1}"
   '';
 
   prehookFreeBSD = ''
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index e58972e5c8a6..177c1b1310f2 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -7,6 +7,7 @@ import ../generic rec {
     ''
       export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
       export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+      export NIX_ENFORCE_NO_SHLIB_UNDEFINED="''${NIX_ENFORCE_NO_SHLIB_UNDEFINED-1}"
       export NIX_IGNORE_LD_THROUGH_GCC=1
     '';
 
