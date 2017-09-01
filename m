From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm-stdenv: fix default stdlib on linux
Date: Fri, 01 Sep 2017 21:01:16 +0000
Message-ID: <28870.patch.69e8dec12858@nixpkgs.nixlore.dev>
In-Reply-To: <28870@nixpkgs.nixlore.dev>
References: <28870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28870/commits/69e8dec128584b0a81df546616bf09cd9e958e64
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-flags.sh  | 3 +++
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 39633fce69a8..22f7e673a187 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -20,6 +20,9 @@ var_templates=(
     NIX+ENFORCE_NO_NATIVE
 )
 
+# Include the default stdlib unless is defined NIX_CXXSTDLIB_COMPILE.
+export NIX_CXXSTDLIB_COMPILE=${NIX_CXXSTDLIB_COMPILE-@default_cxx_stdlib_compile@}
+
 # Accumulate infixes for taking in the right input parameters. See setup-hook
 # for details.
 declare -a role_infixes=()
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index aacaf196f313..2869a16cd535 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -119,7 +119,7 @@ fi
 
 if [[ "$isCpp" = 1 ]]; then
     if [[ "$cppInclude" = 1 ]]; then
-        NIX_@infixSalt@_CFLAGS_COMPILE+=" ${NIX_@infixSalt@_CXXSTDLIB_COMPILE-@default_cxx_stdlib_compile@}"
+        NIX_@infixSalt@_CFLAGS_COMPILE+=" $NIX_@infixSalt@_CXXSTDLIB_COMPILE"
     fi
     NIX_@infixSalt@_CFLAGS_LINK+=" $NIX_@infixSalt@_CXXSTDLIB_LINK"
 fi
