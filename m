From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] qesteidutil: init at 3.12.2.1206
Date: Tue, 26 Apr 2016 21:56:22 +0000
Message-ID: <15016.patch.5dbb42ce6c41@nixpkgs.nixlore.dev>
In-Reply-To: <15016@nixpkgs.nixlore.dev>
References: <15016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15016/commits/5dbb42ce6c41f8245a799f4260d860315e806e2a
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/qesteidutil/default.nix | 31 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/security/qesteidutil/default.nix

diff --git a/pkgs/tools/security/qesteidutil/default.nix b/pkgs/tools/security/qesteidutil/default.nix
new file mode 100644
index 000000000000..e05dee4ef9af
--- /dev/null
+++ b/pkgs/tools/security/qesteidutil/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, cmake, ccid, qttools, qttranslations, pkgconfig, pcsclite
+, hicolor_icon_theme }:
+
+stdenv.mkDerivation rec {
+
+  version = "3.12.2.1206";
+  name = "qesteidutil-${version}";
+  
+  src = fetchurl {
+    url = "https://installer.id.ee/media/ubuntu/pool/main/q/qesteidutil/qesteidutil_3.12.2.1206.orig.tar.xz";
+    sha256 = "1v1i0jlycjjdg6wi4cpm1il5v1zn8dfj82mrfvsjy6j9rfzinkda";
+  };
+
+  unpackPhase = ''
+    mkdir src
+    tar xf $src -C src
+    cd src
+  '';
+
+  buildInputs = [ cmake ccid qttools pkgconfig pcsclite qttranslations
+                  hicolor_icon_theme
+                ];
+  
+  meta = with stdenv.lib; {
+    description = "UI application for managing smart card PIN/PUK codes and certificates";
+    homepage = "http://www.id.ee/";
+    license = licenses.lgpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.jagajaga ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ee6c190ad44..304cdce4cd7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2978,6 +2978,8 @@ in
     qt = qt4;
   };
 
+  qesteidutil = qt5.callPackage ../tools/security/qesteidutil { } ;
+
   qgifer = callPackage ../applications/video/qgifer {
     giflib = giflib_4_1;
     qt = qt4;
