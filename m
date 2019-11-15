From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ! nixfmt
Date: Fri, 15 Nov 2019 15:46:01 +0000
Message-ID: <73461.patch.e62bbe613e01@nixpkgs.nixlore.dev>
In-Reply-To: <73461@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461/commits/e62bbe613e01c0eb9ef1c6ad4529193394740070
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/pplatex/default.nix | 65 ++++++++-----------
 1 file changed, 26 insertions(+), 39 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
index 2bf92f4d4638..2c0b9e53891b 100644
--- a/pkgs/tools/typesetting/tex/pplatex/default.nix
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -1,45 +1,32 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkgconfig,
-  pcre,
-} :
-  stdenv.mkDerivation rec {
-    pname = "pplatex";
-    version = "unstable-2015-09-14";
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, pcre, }:
+stdenv.mkDerivation rec {
+  pname = "pplatex";
+  version = "unstable-2015-09-14";
 
-    src = fetchFromGitHub {
-      owner = "stefanhepp";
-      repo = "pplatex";
-      rev = "5cec891ad6aec0115081cdd114ae1cc4f1ed7c06";
-      sha256 = "0wrkkbz6b6x91650nm8gccz7xghlp7b1i31fxwalz9xw3py9xygb";
-    };
+  src = fetchFromGitHub {
+    owner = "stefanhepp";
+    repo = "pplatex";
+    rev = "5cec891ad6aec0115081cdd114ae1cc4f1ed7c06";
+    sha256 = "0wrkkbz6b6x91650nm8gccz7xghlp7b1i31fxwalz9xw3py9xygb";
+  };
 
-    nativeBuildInputs =
-    [
-      cmake
-      pkgconfig
-    ];
+  nativeBuildInputs = [ cmake pkgconfig ];
 
-    buildInputs =
-    [
-      pcre
-    ];
+  buildInputs = [ pcre ];
 
-    installPhase = ''
-      runHook preInstall
-      install -Dm555 src/pplatex "$out"/bin/pplatex
-      runHook postInstall
-    '';
-    
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 src/pplatex "$out"/bin/pplatex
+    runHook postInstall
+  '';
 
-    meta = with stdenv.lib; {
-      description = "A tool to reformat the output of latex and friends into readable messages";
-      homepage = "https://github.com/stefanhepp/pplatex";
-      license = licenses.gpl3Plus;
-      maintainers = [ maintainers.srgom ];
-      platforms = platforms.linux;
-    };
-  }
+  meta = with stdenv.lib; {
+    description =
+      "A tool to reformat the output of latex and friends into readable messages";
+    homepage = "https://github.com/stefanhepp/pplatex";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.srgom ];
+    platforms = platforms.linux;
+  };
+}
 
