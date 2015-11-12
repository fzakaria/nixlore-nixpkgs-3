From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binkplayer: init
Date: Thu, 12 Nov 2015 01:55:28 +0000
Message-ID: <10981.patch.492f9c878f5e@nixpkgs.nixlore.dev>
In-Reply-To: <10981@nixpkgs.nixlore.dev>
References: <10981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10981/commits/492f9c878f5ea8bf05738cc81aed09657deda400
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/binkplayer/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/video/binkplayer/default.nix

diff --git a/pkgs/applications/video/binkplayer/default.nix b/pkgs/applications/video/binkplayer/default.nix
new file mode 100644
index 000000000000..40357ecd75d9
--- /dev/null
+++ b/pkgs/applications/video/binkplayer/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, requireFile, p7zip, SDL, openalSoft }:
+
+let
+  deps = stdenv.lib.makeLibraryPath [ SDL openalSoft ];
+
+in stdenv.mkDerivation {
+  name = "BinkPlayer";
+
+  src = requireFile {
+    url = "http://www.radgametools.com/down/Bink/BinkLinuxPlayer.7z";
+    name = "BinkLinuxPlayer.7z";
+    sha256 = "04pa2bad81hw5nx6a5zh6ab0rmcdwfqh3ifh5n7fbly90hm9vfwh";
+  };
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    cd $out/bin
+    7z x $src
+    chmod +x BinkPlayer
+    patchelf \
+      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
+      --set-rpath ${deps} \
+      BinkPlayer
+  '';
+
+  nativeBuildInputs = [ p7zip ];
+
+  meta = with stdenv.lib; {
+    description = "Play Bink files (or compiled Bink EXE files) from the command line";
+    homepage = "http://www.radgametools.com/bnkmain.htm";
+    license = licenses.unfree;
+    platforms = [ "i686-linux" ];
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd12387c1cc6..9500a553a4cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11013,6 +11013,8 @@ let
 
   bibletime = callPackage ../applications/misc/bibletime { };
 
+  binkplayer = callPackage_i686 ../applications/video/binkplayer { };
+
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee { };
   bitlbee-plugins = callPackage ../applications/networking/instant-messengers/bitlbee/plugins.nix { };
 
