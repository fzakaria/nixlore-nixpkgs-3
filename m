From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/80] Do not fetch individual sources for musl-utils
Date: Thu, 23 May 2019 20:54:52 +0000
Message-ID: <61972.patch.724b5349a236@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/724b5349a236329d6d03e49b20728389f923d4c2
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/uriparser/default.nix           |  2 +-
 pkgs/os-specific/linux/musl-utils/default.nix | 46 +++++++++++--------
 2 files changed, 29 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/uriparser/default.nix b/pkgs/development/libraries/uriparser/default.nix
index afddfa951c02..d10f619146b9 100644
--- a/pkgs/development/libraries/uriparser/default.nix
+++ b/pkgs/development/libraries/uriparser/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig doxygen graphviz ];
   buildInputs = lib.optional doCheck cpptest;
-  configureFlags = lib.optional (!doCheck) "--disable-tests";
+  configureFlags = lib.optional (!doCheck) "--disable-test";
 
   doCheck = stdenv.buildPlatform.system == stdenv.hostPlatform.system;
 
diff --git a/pkgs/os-specific/linux/musl-utils/default.nix b/pkgs/os-specific/linux/musl-utils/default.nix
index f2ce9b2e3df0..37391fecc6cb 100644
--- a/pkgs/os-specific/linux/musl-utils/default.nix
+++ b/pkgs/os-specific/linux/musl-utils/default.nix
@@ -1,35 +1,45 @@
-{ stdenv, lib, musl, ... }:
+{ stdenv, lib, musl, fetchFromGitHub, ... }:
 
 with lib;
 
-let
-  getent_c = builtins.fetchurl {
-    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getent.c;
-    sha256 = "0b4jqnsmv1hjgcz7db3vd61k682aphl59c3yhwya2q7mkc6g48xk";
-  };
+# let
+#   getent_c = builtins.fetchurl {
+#     url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getent.c;
+#     sha256 = "0b4jqnsmv1hjgcz7db3vd61k682aphl59c3yhwya2q7mkc6g48xk";
+#   };
 
-  getconf_c = builtins.fetchurl {
-    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getconf.c;
-    sha256 = "0z14ml5343p5gapxw9fnbn2r72r7v2gk8662iifjrblh6sxhqzfq";
-  };
+#   getconf_c = builtins.fetchurl {
+#     url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getconf.c;
+#     sha256 = "0z14ml5343p5gapxw9fnbn2r72r7v2gk8662iifjrblh6sxhqzfq";
+#   };
 
-  iconv_c = builtins.fetchurl {
-    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/iconv.c;
-    sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
-  };
+#   iconv_c = builtins.fetchurl {
+#     url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/iconv.c;
+#     sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
+#   };
 
-in stdenv.mkDerivation rec {
+# in
+ stdenv.mkDerivation rec {
   name = "musl-utils-${version}";
   version = "1.1.20";
 
+  src = fetchFromGitHub {
+    owner = "alpinelinux";
+    repo = "aports";
+    rev = "89a718d88ec7466e721f3bbe9ede5ffe58061d78";
+    sha256 = "1jvany3fpywgblr3n5swqk1q0hxnilv0js4rvwhns48llamyn64n";
+  };
+
   buildInputs = [ musl ];
 
   unpackPhase = "true";
 
+  configurePhase = "true";
+
   buildPhase = ''
-     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getent_c} -o getent
-     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getconf_c} -o getconf
-     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${iconv_c} -o iconv
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc $src/main/musl/getent.c -o getent
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc $src/main/musl/getconf.c -o getconf
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc $src/main/musl/iconv.c -o iconv
   '';
 
   installPhase = ''
