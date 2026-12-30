From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: 26.08.0.225 -> 26.11.0.103
Date: Wed, 30 Dec 2026 14:58:32 +0000
Message-ID: <609465.patch.eba6a55e1935@nixpkgs.nixlore.dev>
In-Reply-To: <609465@nixpkgs.nixlore.dev>
References: <609465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609465/commits/eba6a55e1935236b87b5b7c1be6ef5b91f5abe39
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/citrix-workspace/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index bab881bc3ec0..73f14d1d6651 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -111,17 +111,17 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "citrix-workspace";
-  version = "26.08.0.225";
+  version = "26.11.0.103";
 
   src = requireFile rec {
     name = "linuxx64-${finalAttrs.version}.tar.gz";
-    sha256 = "185sbj67b12iz2s49g0q1ixby79r8c2xflsvl2fghmh6ap1d8ca2";
+    sha256 = "0glkijmz9qivy11dx192g4g5zxy03wk7f6r9z29b149412mm7n73";
 
     message = ''
       In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
       the 64-bit binaries, .tar.gz from:
 
-      https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html
+      https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-2611.html
 
       (if you do not find version ${finalAttrs.version} there, try at
       https://www.citrix.com/downloads/workspace-app/)
@@ -396,6 +396,11 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s "$ICAInstDir/util/libgstflatstm1.0.so" \
         "$ICAInstDir/gst-plugins/libgstflatstm.so"
 
+      # Expose bundled OpenCV 5.0 libs under their .so.500 SONAMEs.
+      for lib in core flann geometry imgcodecs imgproc; do
+        ln -sf "third_party/libopencv_$lib.so.5.0.0" "$ICAInstDir/lib/libopencv_$lib.so.500"
+      done
+
       # `hinst` disables multimedia when it cannot link into FHS plugin
       # directories. In Nix we provide the plugin path via wrappers instead.
       sed -i 's/^MultiMedia=Off$/MultiMedia=On/' "$ICAInstDir/config/module.ini"
@@ -471,6 +476,6 @@ stdenv.mkDerivation (finalAttrs: {
       khaneliman
       flacks
     ];
-    homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+    homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-2611.html";
   };
 })
