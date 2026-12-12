From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] taskflow: fix build with clang 22+
Date: Sat, 12 Dec 2026 15:19:34 +0000
Message-ID: <601400.patch.e0cd762e9e27@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e0cd762e9e270f3f860337c90d87068d7659661d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151934.bjtZwskt2WmgMjAVWZLszipP27tmSEIYahZvu4f_T7Q@z>

doctest 2.5.0+ tries to work around some changes in clang 22, which
seems like the right move for most users. however, taskflow uses several
doctest declarations on the same line via macros, which breaks the test
compilation. in https://redirect.github.com/doctest/doctest/pull/1079,
doctest upstream describes how to effectively opt-out, so let's use the
relevant define to do that.
---
 pkgs/by-name/ta/taskflow/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ta/taskflow/package.nix b/pkgs/by-name/ta/taskflow/package.nix
index 5db3cbcd2e71..5e810551d8cf 100644
--- a/pkgs/by-name/ta/taskflow/package.nix
+++ b/pkgs/by-name/ta/taskflow/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # replace this with the native TF_USE_SYSTEM_DOCTEST once
+    # https://github.com/taskflow/taskflow/pull/820 is released.
     (replaceVars ./unvendor-doctest.patch {
       inherit doctest;
     })
@@ -54,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # building the tests implies running them in the buildPhase
     (lib.cmakeBool "TF_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+
+    # taskflow registers many tests in one macro, which breaks with newer
+    # doctest versions which try to accomodate for clang 22+. use the opt-out
+    # described in https://github.com/doctest/doctest/pull/1079.
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DDOCTEST_COUNTER=__COUNTER__")
   ];
 
   doCheck = true;
