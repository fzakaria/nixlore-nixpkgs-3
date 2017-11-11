From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anura: init at 20171110
Date: Sat, 11 Nov 2017 03:11:56 +0000
Message-ID: <31511.patch.1d668594c37e@nixpkgs.nixlore.dev>
In-Reply-To: <31511@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511/commits/1d668594c37ed076be7a1cea108403ce2e6759cb
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anura is the game engine that powers the games frogatto & argentum age.
---
 pkgs/games/anura/default.nix    | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/games/anura/default.nix

diff --git a/pkgs/games/anura/default.nix b/pkgs/games/anura/default.nix
new file mode 100644
index 000000000000..647844ac143b
--- /dev/null
+++ b/pkgs/games/anura/default.nix
@@ -0,0 +1,30 @@
+{ SDL2 , SDL2_image, SDL2_ttf, SDL2_mixer
+, stdenv, pkgconfig, icu, boost, glew, cairo
+, fetchgit, which
+}:
+stdenv.mkDerivation {
+  name = "anura";
+  version = "20171110";
+
+  nativeBuildInputs = [  pkgconfig icu.dev which ];
+  buildInputs = [ boost SDL2.dev SDL2_image SDL2_mixer SDL2_ttf glew cairo ];
+
+  installPhase = ''
+      mkdir -p $out/bin
+      install -p anura $out/bin/anura
+  '';
+
+  src = fetchgit {
+    url = https://github.com/anura-engine/anura.git;
+    rev = "fee247c573005777de9f6eb67debc83988818898";
+    fetchSubmodules = true;
+    sha256 = "03j6ld0g8kh5x6d2qna1rrp8jzs587a5zw2qz71w5ryqn8w4jdil";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Game engine used by argentum, frogatto";
+    licenses = licenses.gpl3;
+    homepage = https://github.com/anura-engine/anura;
+    maintainers = [ maintainers.teto ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160936af5ae9..105690638030 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -438,6 +438,8 @@ with pkgs;
 
   ansifilter = callPackage ../tools/text/ansifilter {};
 
+  anura = callPackage ../games/anura { };
+
   apktool = callPackage ../development/tools/apktool {
     buildTools = androidenv.buildTools;
   };
