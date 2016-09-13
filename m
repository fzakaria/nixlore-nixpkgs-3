From: "Greyson Fischer" <greyson@foosoft.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom_us: init at 2.0.63547.0830
Date: Tue, 13 Sep 2016 16:10:05 +0000
Message-ID: <18563.patch.3f2610151391@nixpkgs.nixlore.dev>
In-Reply-To: <18563@nixpkgs.nixlore.dev>
References: <18563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18563/commits/3f2610151391509196572ef57cd51783d504197c
X-GitHub-Login: greyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client for zoom.us, a web conferencing client.
---
 .../networking/zoom_us/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/zoom_us/default.nix

diff --git a/pkgs/applications/networking/zoom_us/default.nix b/pkgs/applications/networking/zoom_us/default.nix
new file mode 100644
index 000000000000..d5a588ff1ae1
--- /dev/null
+++ b/pkgs/applications/networking/zoom_us/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+let
+  version = "2.0.63547.0830";
+in stdenv.mkDerivation {
+  name = "zoom_us-${version}";
+  src = fetchurl {
+    url = "https://zoom.us/client/${version}/zoom_x86_64.tar.xz";
+    sha256 = "1c843z99sv1blnhrhi78n8djk590zp89a19rjhkmyhpqrgj0x02x";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"/{opt,bin}
+    cp -ra * "$out/opt"
+    ln -s "$out/opt/ZoomLauncher" "$out/bin/ZoomLauncher"
+    ln -s ZoomLauncher "$out/bin/zoom"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Video Conferencing and Web Conferencing Service";
+    license = licenses.unfree;
+    homepage = "http://zoom.us";
+    platforms = platforms.x86_64;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 486950c65bc1..cbf4b48c2dc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15674,6 +15674,8 @@ in
     pygtk = pyGtkGlade;
   };
 
+  zoom_us = callPackage ../applications/networking/zoom_us {};
+
   zotero = callPackage ../applications/office/zotero {
     firefox = firefox-esr-unwrapped;
   };
