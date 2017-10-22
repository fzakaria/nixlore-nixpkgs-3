From: "CrazedProgrammer" <crazedprogrammer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] astah-community: init at 7.2.0
Date: Sun, 22 Oct 2017 15:38:42 +0000
Message-ID: <30691.patch.02ab89e09c13@nixpkgs.nixlore.dev>
In-Reply-To: <30691@nixpkgs.nixlore.dev>
References: <30691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30691/commits/02ab89e09c130f9e8ccf42e7edca7fe9de0cd5de
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/astah-community/default.nix      | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/graphics/astah-community/default.nix

diff --git a/pkgs/applications/graphics/astah-community/default.nix b/pkgs/applications/graphics/astah-community/default.nix
new file mode 100644
index 000000000000..bd55cb9468d4
--- /dev/null
+++ b/pkgs/applications/graphics/astah-community/default.nix
@@ -0,0 +1,61 @@
+{ stdenv, fetchurl, makeWrapper, makeDesktopItem, unzip, jre }:
+
+let
+
+  name = "astah-community";
+  version = "7.2.0";
+  postfix = "1ff236";
+  desktopIcon = fetchurl {
+    name = "${name}.png";
+    url = "https://aur.archlinux.org/cgit/aur.git/plain/astah_community.png?h=astah-community&id=94710b5a6aadcaf489022b0f0e61f8832ae6fa87";
+    sha256 = "0knlknwfqqnhg63sxxpia5ykn397id31gzr956wnn6yjj58k3ckm";
+  };
+  mimeXml = fetchurl {
+    name = "${name}.xml";
+    url = "https://aur.archlinux.org/cgit/aur.git/plain/astah_community.xml?h=astah-community&id=94710b5a6aadcaf489022b0f0e61f8832ae6fa87";
+    sha256 = "096n2r14ddm97r32i4sbp7v4qdmwn9sxy7lwphcx1nydppb0m97b";
+  };
+  desktopItem = makeDesktopItem {
+    name = name;
+    exec = "astah %U";
+    icon = "${desktopIcon}";
+    comment = "Lightweight, easy-to-use, and free UML2.x modeler";
+    desktopName = "Astah* Community";
+    genericName = "Astah* Community";
+    mimeType = "application/x-astah";
+    categories = "Application;Development;";
+    extraEntries = "NoDisplay=false";
+  };
+
+in
+
+stdenv.mkDerivation {
+  name = "${name}-${version}";
+
+  src = fetchurl {
+    url = "http://cdn.change-vision.com/files/${name}-${stdenv.lib.replaceStrings ["."] ["_"] version}-${postfix}.zip";
+    sha256 = "1lkl30jdjiarvh2ap9rjabvrq9qhrlmfrasv3vvkag22y9w4l499";
+  };
+
+  buildInputs = [ unzip makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/share
+    mkdir -p $out/share/pixmaps
+    mkdir -p $out/share/mime/packages
+    mkdir -p $out/bin
+    cp -r . $out/share/astah
+    cp -r ${desktopItem}/share/applications $out/share/applications
+    cp ${desktopIcon} $out/share/pixmaps/${name}.png
+    cp ${mimeXml} $out/share/mime/packages/${name}.xml
+
+    makeWrapper ${jre}/bin/java $out/bin/astah \
+      --add-flags "-jar $out/share/astah/astah-community.jar"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Lightweight, easy-to-use, and free UML2.x modeler";
+    homepage = http://astah.net/editions/community;
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfb50c829691..f8b3983b4959 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13710,6 +13710,8 @@ with pkgs;
 
   aseprite = callPackage ../applications/editors/aseprite { };
 
+  astah-community = callPackage ../applications/graphics/astah-community { };
+
   astroid = callPackage ../applications/networking/mailreaders/astroid { };
 
   audacious = callPackage ../applications/audio/audacious { };
