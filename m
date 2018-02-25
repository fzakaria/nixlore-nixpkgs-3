From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rapidjson: fix owner & build for gcc 7 or later.
Date: Sun, 25 Feb 2018 22:51:09 +0000
Message-ID: <35589.patch.9017468055b8@nixpkgs.nixlore.dev>
In-Reply-To: <35589@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589/commits/9017468055b8ae5e01ed00e634703613f9b8b872
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rapidjson/default.nix           |  9 ++++++--
 .../rapidjson/disable-implicit-warnings.patch | 22 +++++++++++++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/rapidjson/disable-implicit-warnings.patch

diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
index 5e9a11d42512..2f604dc9fcc0 100644
--- a/pkgs/development/libraries/rapidjson/default.nix
+++ b/pkgs/development/libraries/rapidjson/default.nix
@@ -1,16 +1,21 @@
-{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake }:
+{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "rapidjson-${version}";
   version = "1.1.0";
 
   src = fetchFromGitHub {
-    owner = "miloyip";
+    owner = "Tencent";
     repo = "rapidjson";
     rev = "v${version}";
     sha256 = "1jixgb8w97l9gdh3inihz7avz7i770gy2j2irvvlyrq3wi41f5ab";
   };
 
+  # Fix gcc 7 and later warnings until new release of rapidjson.
+  patches = [
+    ./disable-implicit-warnings.patch
+  ];
+
   nativeBuildInputs = [ pkgconfig cmake ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/rapidjson/disable-implicit-warnings.patch b/pkgs/development/libraries/rapidjson/disable-implicit-warnings.patch
new file mode 100644
index 000000000000..bca37cbbab0e
--- /dev/null
+++ b/pkgs/development/libraries/rapidjson/disable-implicit-warnings.patch
@@ -0,0 +1,22 @@
+commit e3c3cd3bd5b8feae804ae15d97744774ef301cbb
+Author: Tom Hunger <tehunger@gmail.com>
+Date:   Sun Feb 25 22:26:38 2018 +0000
+
+    bla
+
+diff --git a/include/rapidjson/internal/regex.h b/include/rapidjson/internal/regex.h
+index 422a5240..d24d513c 100644
+--- a/include/rapidjson/internal/regex.h
++++ b/include/rapidjson/internal/regex.h
+@@ -40,6 +40,11 @@ RAPIDJSON_DIAG_OFF(4512) // assignment operator could not be generated
+ #define RAPIDJSON_REGEX_VERBOSE 0
+ #endif
+ 
++#if __GNUC__ >= 7
++RAPIDJSON_DIAG_PUSH
++RAPIDJSON_DIAG_OFF(implicit-fallthrough)
++#endif
++
+ RAPIDJSON_NAMESPACE_BEGIN
+ namespace internal {
+ 
