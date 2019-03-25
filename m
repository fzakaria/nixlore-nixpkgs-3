From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jadx: init at 0.9.0
Date: Mon, 25 Mar 2019 01:02:55 +0000
Message-ID: <58232.patch.aaf14b7cb487@nixpkgs.nixlore.dev>
In-Reply-To: <58232@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232/commits/aaf14b7cb4877ac7659b6bfa6a6d69a7590c565a
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jadx-bin/default.nix | 55 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/security/jadx-bin/default.nix

diff --git a/pkgs/tools/security/jadx-bin/default.nix b/pkgs/tools/security/jadx-bin/default.nix
new file mode 100644
index 000000000000..d1c325869cdc
--- /dev/null
+++ b/pkgs/tools/security/jadx-bin/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, fetchurl, makeWrapper, jre, unzip, makeDesktopItem }:
+
+let
+  version = "0.9.0";
+  name = "jadx-bin-${version}";
+
+
+  desktopItem = launcher: makeDesktopItem {
+    name = "jadx-gui";
+    exec = "${launcher} %F";
+    comment = "Java Decompiler";
+    desktopName = "jadx GUI";
+    genericName = "Java and Android Decompiler";
+    mimeType = "application/x-java-archive;application/x-java";
+    categories = "Development;Debugger;";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Dex to Java decompiler";
+    homepage    = "https://github.com/skylot/jadx";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = [ maintainers.artemist ];
+  };
+
+    src = fetchurl {
+      url    = "https://github.com/skylot/jadx/archive/v${version}/jadx-${version}.zip";
+      sha256 = "00yi5gfnz0zxkc4v405w5b8sg0x4xb2q5cai0v1gz2yzd7q9vx6j";
+    };
+
+    nativeBuildInputs = [ unzip makeWrapper ];
+
+    unpackCmd = "unzip -d jadx-${version} $curSrc"; # This would otherwise create multiple directories
+
+  origJadx = stdenv.mkDerivation rec {
+    inherit src name version nativeBuildInputs unpackCmd;
+
+    installPhase = ''
+      mkdir -p $out/bin $out/lib
+      cp lib/*.jar $out/lib
+      cp bin/jadx bin/jadx-gui $out/bin
+    '';
+  };
+
+in stdenv.mkDerivation rec {
+  inherit src name version meta nativeBuildInputs unpackCmd;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper ${origJadx}/bin/jadx-gui $out/bin/jadx-gui \
+      --set JAVA_HOME ${jre.home}
+    makeWrapper ${origJadx}/bin/jadx $out/bin/jadx \
+      --set JAVA_HOME ${jre.home}
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ace5f7c99cb..d72dcfefbf25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3614,6 +3614,8 @@ in
 
   jade = callPackage ../tools/text/sgml/jade { };
 
+  jadx = callPackage ../tools/security/jadx-bin { };
+
   jazzy = callPackage ../development/tools/jazzy { };
 
   jd = callPackage ../development/tools/jd { };
