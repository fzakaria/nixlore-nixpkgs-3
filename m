From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jadx: use one derivation instead of two
Date: Mon, 25 Mar 2019 01:02:56 +0000
Message-ID: <58232.patch.1ef7ea220a82@nixpkgs.nixlore.dev>
In-Reply-To: <58232@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232/commits/1ef7ea220a8264c1c970e782143870c1d2e413da
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jadx-bin/default.nix | 42 +++++++++---------------
 1 file changed, 15 insertions(+), 27 deletions(-)

diff --git a/pkgs/tools/security/jadx-bin/default.nix b/pkgs/tools/security/jadx-bin/default.nix
index d1c325869cdc..88c5010532ba 100644
--- a/pkgs/tools/security/jadx-bin/default.nix
+++ b/pkgs/tools/security/jadx-bin/default.nix
@@ -1,13 +1,12 @@
 { stdenv, fetchurl, makeWrapper, jre, unzip, makeDesktopItem }:
 
-let
+stdenv.mkDerivation rec {
   version = "0.9.0";
   name = "jadx-bin-${version}";
 
-
-  desktopItem = launcher: makeDesktopItem {
+  desktopItem = makeDesktopItem {
     name = "jadx-gui";
-    exec = "${launcher} %F";
+    exec = "jadx-gui %F";
     comment = "Java Decompiler";
     desktopName = "jadx GUI";
     genericName = "Java and Android Decompiler";
@@ -23,33 +22,22 @@ let
     maintainers = [ maintainers.artemist ];
   };
 
-    src = fetchurl {
-      url    = "https://github.com/skylot/jadx/archive/v${version}/jadx-${version}.zip";
-      sha256 = "00yi5gfnz0zxkc4v405w5b8sg0x4xb2q5cai0v1gz2yzd7q9vx6j";
-    };
-
-    nativeBuildInputs = [ unzip makeWrapper ];
-
-    unpackCmd = "unzip -d jadx-${version} $curSrc"; # This would otherwise create multiple directories
+  src = fetchurl {
+    url    = "https://github.com/skylot/jadx/archive/v${version}/jadx-${version}.zip";
+    sha256 = "00yi5gfnz0zxkc4v405w5b8sg0x4xb2q5cai0v1gz2yzd7q9vx6j";
+  };
 
-  origJadx = stdenv.mkDerivation rec {
-    inherit src name version nativeBuildInputs unpackCmd;
+  nativeBuildInputs = [ unzip makeWrapper ];
 
-    installPhase = ''
-      mkdir -p $out/bin $out/lib
-      cp lib/*.jar $out/lib
-      cp bin/jadx bin/jadx-gui $out/bin
-    '';
-  };
+  unpackCmd = "unzip -d jadx-${version} $curSrc"; # This would otherwise create multiple directories
 
-in stdenv.mkDerivation rec {
-  inherit src name version meta nativeBuildInputs unpackCmd;
 
   installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${origJadx}/bin/jadx-gui $out/bin/jadx-gui \
-      --set JAVA_HOME ${jre.home}
-    makeWrapper ${origJadx}/bin/jadx $out/bin/jadx \
-      --set JAVA_HOME ${jre.home}
+    mkdir -p $out/bin $out/lib
+    cp lib/*.jar $out/lib
+    cp bin/jadx bin/jadx-gui $out/bin
+    wrapProgram $out/bin/jadx-gui --set JAVA_HOME ${jre.home}
+    wrapProgram $out/bin/jadx --set JAVA_HOME ${jre.home}
+    install -Dm644 "${desktopItem}/share/applications/"* -t "$out/share/applications/"
   '';
 }
