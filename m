From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add selendroid
Date: Fri, 21 Nov 2014 16:29:09 +0000
Message-ID: <5075.patch.e90a1728a31b@nixpkgs.nixlore.dev>
In-Reply-To: <5075@nixpkgs.nixlore.dev>
References: <5075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5075/commits/e90a1728a31b29b5c05dca4a3774078f1870da8c
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/selenium/selendroid/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/selenium/selendroid/default.nix

diff --git a/pkgs/development/tools/selenium/selendroid/default.nix b/pkgs/development/tools/selenium/selendroid/default.nix
new file mode 100644
index 000000000000..e34e479e938a
--- /dev/null
+++ b/pkgs/development/tools/selenium/selendroid/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, makeWrapper, jdk, selenium-server-standalone }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "selendroid-standalone-${version}";
+  version = "0.11.0";
+
+  src = fetchurl {
+    url = "https://github.com/selendroid/selendroid/releases/download/${version}/selendroid-standalone-${version}-with-dependencies.jar";
+    sha256 = "1p6k974pr2634q1g65wx243cxdqhac63x8w2gsmh6vnni0818clk";
+  };
+
+  unpackPhase = "true";
+
+  buildInputs = [ jdk makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/share/lib/selendroid
+    cp $src $out/share/lib/selendroid/${name}.jar
+    makeWrapper ${jdk}/bin/java $out/bin/selendroid \
+      --add-flags "-jar $out/share/lib/selendroid/${name}.jar"
+    makeWrapper ${jdk}/bin/java $out/bin/selendroid-selenium \
+      --add-flags "-Dfile.encoding=UTF-8" \
+      --add-flags "-cp \"$out/share/lib/selendroid/${name}.jar:${selenium-server-standalone}/share/lib/${selenium-server-standalone.name}/${selenium-server-standalone.name}.jar\"" \
+      --add-flags "org.openqa.grid.selenium.GridLauncher"
+  '';
+
+  meta = {
+    homepage = https://code.google.com/p/selenium;
+    description = "Test automation for native or hybrid Android apps and the mobile web.";
+    maintainers = with maintainers; [ offline ];
+    platforms = platforms.all;
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 144853788a79..561292ba96b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4669,6 +4669,8 @@ let
 
   selenium-server-standalone = callPackage ../development/tools/selenium/server { };
 
+  selendroid = callPackage ../development/tools/selenium/selendroid { };
+
   scons = callPackage ../development/tools/build-managers/scons { };
 
   sbt = callPackage ../development/tools/build-managers/sbt { };
