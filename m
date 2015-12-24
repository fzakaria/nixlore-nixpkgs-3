From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsprune: init at 18.2
Date: Thu, 24 Dec 2015 12:28:18 +0000
Message-ID: <11928.patch.2bc8b867c5b9@nixpkgs.nixlore.dev>
In-Reply-To: <11928@nixpkgs.nixlore.dev>
References: <11928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11928/commits/2bc8b867c5b91d84cb7680573dbc765e56067b38
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpsprune/default.nix | 32 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/misc/gpsprune/default.nix

diff --git a/pkgs/applications/misc/gpsprune/default.nix b/pkgs/applications/misc/gpsprune/default.nix
new file mode 100644
index 000000000000..dead3b83dcf8
--- /dev/null
+++ b/pkgs/applications/misc/gpsprune/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, stdenv, bash, jre8 }:
+
+stdenv.mkDerivation rec {
+  name = "gpsprune-${version}";
+  version = "18.2";
+
+  src = fetchurl {
+    url = "http://activityworkshop.net/software/gpsprune/gpsprune_${version}.jar";
+    sha256 = "12zwwiy0jfrwvgrb110flx4b7k3sp3ivx8ijjymdbbk48xil93l2";
+  };
+
+  phases = [ "installPhase" ];
+
+  buildInputs = [ jre8 ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/java
+    cp -v $src $out/share/java/gpsprune.jar
+    cat > $out/bin/gpsprune <<EOF
+    #!${bash}/bin/bash
+    exec ${jre8}/bin/java -jar $out/share/java/gpsprune.jar "\$@"
+    EOF
+    chmod 755 $out/bin/gpsprune
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Application for viewing, editing and converting GPS coordinate data";
+    homepage = http://activityworkshop.net/software/gpsprune/;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.rycee ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2163fd81f78c..23636a2105dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12031,6 +12031,8 @@ let
 
   gpsd = callPackage ../servers/gpsd { };
 
+  gpsprune = callPackage ../applications/misc/gpsprune { };
+
   gtk2fontsel = callPackage ../applications/misc/gtk2fontsel {
     inherit (gnome2) gtk;
   };
