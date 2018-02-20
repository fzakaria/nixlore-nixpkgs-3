From: "Olivier Bourdoux" <olivier.bourdoux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intellij-ultimate : init at 2017.3.4
Date: Tue, 20 Feb 2018 22:06:57 +0000
Message-ID: <35246.patch.34268a4ace95@nixpkgs.nixlore.dev>
In-Reply-To: <35246@nixpkgs.nixlore.dev>
References: <35246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35246/commits/34268a4ace953934df3e63ae592c68bf3059ef7e
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/intellij-ultimate/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/editors/intellij-ultimate/default.nix

diff --git a/pkgs/applications/editors/intellij-ultimate/default.nix b/pkgs/applications/editors/intellij-ultimate/default.nix
new file mode 100644
index 000000000000..818be8ab9cda
--- /dev/null
+++ b/pkgs/applications/editors/intellij-ultimate/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, lib, fetchurl, pkgs, makeWrapper, makeDesktopItem, jetbrains }:
+
+stdenv.mkDerivation rec {
+  name = "intellij-ultimate-${version}";
+  version = "2017.3.4";
+  src = fetchurl {
+    url = "https://download-cf.jetbrains.com/idea/ideaIU-${version}-no-jdk.tar.gz";
+    sha256 = "2931e45d3ee381a51415d9e95e8b42e76544119b33b94edb035b07f68d3e2339";
+    name = "${name}.tar.gz";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontPatchELF = true;
+
+  buildPhase = ":";   # nothing to build
+
+  icon = fetchurl {
+    url = "http://resources.jetbrains.com/storage/products/intellij-idea/img/meta/intellij-idea_logo_300x300.png";
+    sha256 = "1rhgpmbggx8fsvfc2wj00crxlipi5cv3bnps522kdn0f53qyzh4y";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "intellij-ultimate";
+    exec = "intellij-ultimate";
+    icon = "${icon}";
+    comment = "IntelliJ Ultimate";
+    desktopName = "IntelliJ Ultimate";
+    genericName = "IntelliJ";
+    categories = "Application;Development;";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/intellij-ultimate
+    cp -R * $out/share/intellij-ultimate
+    ln -s $out/share/intellij-ultimate/bin/idea.sh $out/bin/intellij-ultimate
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  preFixup = let
+    libPath = lib.makeSearchPathOutput "" "" [
+      jetbrains.jdk
+    ];
+  in ''
+    wrapProgram $out/bin/intellij-ultimate --prefix JAVA_HOME : ${libPath}
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.jetbrains.com/idea;
+    description = "The Java IDE for Professional Developers by JetBrains";
+    license = stdenv.lib.licenses.unfree;
+    maintainers = with maintainers; [ xurei ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffc8abcdf236..255b35892a69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15932,6 +15932,8 @@ with pkgs;
 
   inspectrum = libsForQt5.callPackage ../applications/misc/inspectrum { };
 
+  intellij-ultimate = callPackage ../applications/editors/intellij-ultimate { };
+
   ion3 = callPackage ../applications/window-managers/ion-3 {
     lua = lua5_1;
   };
