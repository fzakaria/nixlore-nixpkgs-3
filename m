From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssb-patchbay: init at 8.1.0
Date: Mon, 17 Feb 2020 14:47:23 +0000
Message-ID: <80359.patch.873cb4e0fb84@nixpkgs.nixlore.dev>
In-Reply-To: <80359@nixpkgs.nixlore.dev>
References: <80359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80359/commits/873cb4e0fb84883c3af255319b46a9c717cfa3f7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged using ssb-patchwork as a template.
---
 .../networking/ssb/patchbay/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/networking/ssb/patchbay/default.nix

diff --git a/pkgs/applications/networking/ssb/patchbay/default.nix b/pkgs/applications/networking/ssb/patchbay/default.nix
new file mode 100644
index 000000000000..38ff7e220c7d
--- /dev/null
+++ b/pkgs/applications/networking/ssb/patchbay/default.nix
@@ -0,0 +1,49 @@
+{ appimageTools, symlinkJoin, lib, fetchurl, makeDesktopItem }:
+
+let
+  pname = "ssb-patchbay";
+  version = "8.1.0";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url =
+      "https://github.com/ssbc/patchbay/releases/download/v${version}/patchbay-Linux-${version}-x86_64.AppImage";
+    sha256 = "0cinbjxbm1wg24fhlhkr6cyv4rh6nh2dammm1r62a0p0frljrx7l";
+  };
+
+  binary = appimageTools.wrapType2 {
+    name = pname;
+    inherit src;
+  };
+  # we only use this to extract the icon
+  appimage-contents = appimageTools.extractType2 { inherit name src; };
+
+  desktopItem = makeDesktopItem {
+    name = "ssb-patchbay";
+    exec = "${binary}/bin/ssb-patchbay";
+    icon = "ssb-patchbay.png";
+    comment = "Decentralized messaging and sharing app";
+    desktopName = "Patchbay";
+    genericName = "Patchbay";
+    categories = "Network;";
+  };
+
+in symlinkJoin {
+  inherit name;
+  paths = [ binary ];
+
+  postBuild = ''
+    mkdir -p $out/share/pixmaps/ $out/share/applications
+    cp ${appimage-contents}/patchbay.png $out/share/pixmaps
+    cp ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = with lib; {
+    description =
+      "An alternative Secure Scuttlebutt client interface that is fully compatible with Patchwork";
+    homepage = "https://www.scuttlebutt.nz/";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0827c15d33c..dad86b45b167 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6632,6 +6632,7 @@ in
 
   svgcleaner = callPackage ../tools/graphics/svgcleaner { };
 
+  ssb-patchbay = callPackage ../applications/networking/ssb/patchbay { };
   ssb-patchwork = callPackage ../applications/networking/ssb/patchwork { };
 
   ssdeep = callPackage ../tools/security/ssdeep { };
