From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] dtrace: patch impurities
Date: Sun, 08 Apr 2018 23:55:40 +0000
Message-ID: <38624.patch.4cfb96350703@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624/commits/4cfb96350703acaea45571e06d54abef118ec6fc
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/dtrace/xcode.nix    | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/dtrace/xcode.nix b/pkgs/os-specific/darwin/apple-source-releases/dtrace/xcode.nix
index 3fb31fda166e..dd193f2c07dc 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dtrace/xcode.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/dtrace/xcode.nix
@@ -1,4 +1,4 @@
-{ appleDerivation, xcbuild, CoreSymbolication, xnu, bison, flex, darling }:
+{ appleDerivation, xcbuild, CoreSymbolication, xnu, bison, flex, darling, stdenv }:
 
 appleDerivation {
   buildInputs = [ xcbuild CoreSymbolication xnu bison flex darling ];
@@ -6,6 +6,14 @@ appleDerivation {
   NIX_LDFLAGS = "-L./Products/Release";
   xcbuildFlags = "-target dtrace";
 
+  patchPhase = ''
+    substituteInPlace dtrace.xcodeproj/project.pbxproj --replace "/usr/sbin" ""
+    substituteInPlace libdtrace/dt_open.c \
+      --replace "/usr/bin/clang" "${stdenv.cc}/bin/cpp" \
+      --replace "/usr/bin/ld" "${stdenv.cc}/bin/ld" \
+      --replace "/usr/bin/dtrace" $out/lib/dtrace
+  '';
+
   # hack to handle xcbuild's broken lex handling
   preBuild = ''
     cd libdtrace
@@ -31,5 +39,7 @@ appleDerivation {
 
     mkdir $out/bin
     cp Products/Release/dtrace $out/bin
+
+    mkdir -p $out/lib/dtrace
   '';
 }
