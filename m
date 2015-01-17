From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add 3dfsb
Date: Sat, 17 Jan 2015 17:38:08 +0000
Message-ID: <5815.patch.9b049948fa4b@nixpkgs.nixlore.dev>
In-Reply-To: <5815@nixpkgs.nixlore.dev>
References: <5815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5815/commits/9b049948fa4b52c868c2bcfed89a180ca1536f5c
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/3dfsb/default.nix | 32 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/3dfsb/default.nix

diff --git a/pkgs/applications/misc/3dfsb/default.nix b/pkgs/applications/misc/3dfsb/default.nix
new file mode 100644
index 000000000000..96bcfbd6bfe6
--- /dev/null
+++ b/pkgs/applications/misc/3dfsb/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, makeWrapper, glibc, fetchgit, pkgconfig, SDL, SDL_image, SDL_stretch,
+  mesa, mesa_glu, freeglut, gst_all_1, gtk2, file, imagemagick }:
+
+stdenv.mkDerivation {
+  name = "3dfsb-1.0";
+
+  meta = with stdenv.lib; {
+    description = "3D File System Browser - cleaned up and improved fork of the old tdfsb which runs on GNU/Linux and should also run on BeOS/Haiku and FreeBSD";
+    homepage = "https://github.com/tomvanbraeckel/3dfsb";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ eduarrrd ];
+  };
+
+  src = fetchgit {
+    url = "git://github.com/tomvanbraeckel/3dfsb.git";
+    rev = "a69a9dfad42acbe2816328d11b58b65f4186c4c5";
+    sha256 = "191ndg4vfanjfx4qh186sszyy4pphx3l41rchins9mg8y5rm5ffp";
+  };
+
+  buildInputs = with gst_all_1; [ makeWrapper glibc pkgconfig SDL SDL_image SDL_stretch mesa_glu freeglut gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav gtk2 file imagemagick ];
+
+  buildPhase = "sh ./compile.sh";
+  dontStrip = true;
+
+  installPhase = "mkdir $out/bin/ && cp 3dfsb $out/bin/";
+
+  preFixup = ''
+    wrapProgram $out/bin/3dfsb \
+     --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261dec92aba5..54f694e462e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -444,6 +444,10 @@ let
 
   ### TOOLS
 
+  "3dfsb" = callPackage ../applications/misc/3dfsb {
+    glibc = glibc.override { debugSymbols = true; };
+  };
+
   abduco = callPackage ../tools/misc/abduco { };
 
   acct = callPackage ../tools/system/acct { };
