From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wineasio: init at 0.9.2
Date: Tue, 22 Sep 2015 22:01:29 +0000
Message-ID: <10006.patch.b84fba4c2da2@nixpkgs.nixlore.dev>
In-Reply-To: <10006@nixpkgs.nixlore.dev>
References: <10006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10006/commits/b84fba4c2da2af424560bdbf134f30d589ffbd93
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/wineasio.nix | 45 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/misc/emulators/wine/wineasio.nix

diff --git a/pkgs/misc/emulators/wine/wineasio.nix b/pkgs/misc/emulators/wine/wineasio.nix
new file mode 100644
index 000000000000..e1564c7fcfd7
--- /dev/null
+++ b/pkgs/misc/emulators/wine/wineasio.nix
@@ -0,0 +1,45 @@
+{ stdenv, wine, fetchurl, asiosdk, system, ed, libjack2 } :
+
+# TODO:
+# - Wine should use ASIO for audio, see audio tab in winecfg.
+#   To switch audio to ASIO edit registry HKEY_CURRENT_USER\Software\Wine\Drivers,
+#   Add entry 'Audio=alsa'.
+# - Wine can't find wineasio.dll.so, users need to put this in $wine/lib/wine
+#   but users should not have to do this.
+# - When running: ??????
+# Cannot create thread res = 11
+# JackMessageBuffer::Create cannot start thread
+# Cannot create message buffer
+# Cannot create thread res = 11
+# Cannot start Jack client listener
+# Cannot start channel
+
+stdenv.mkDerivation rec {
+  name = "wineasio-0.9.2";
+  src = fetchurl {
+      url = "mirror://sourceforge/wineasio/${name}.tar.gz";
+      sha256 = "02xgj9yr03yqy600m93ds4j491kwi0mxigjq0pf0ghyflh82vg4z";
+  };
+  buildInputs = [ wine asiosdk ed libjack2 ];
+  preBuild = ''
+    cp ${asiosdk}/common/asio.h .
+    ln -s ${wine}/include/wine ${wine}/include/wine/windows .
+    #${if system == "x86_64-linux" then "./prepare_64bit_asio" else ""}
+  '';
+  makeFlags = [
+    (if system == "x86_64-linux" then "-f Makefile64" else "")
+    # Prefix is only set to find include files
+   "PREFIX=${wine}"
+  ];
+  installPhase = ''
+    mkdir -p $out/lib/wine/
+    cp wineasio.dll.so $out/lib/wine/
+  '';
+  meta = {
+    description = "ASIO driver for WINE";
+    license = stdenv.lib.licenses.lgpl21;
+    homepage = http://sourceforge.net/projects/wineasio/;
+    maintainers = with stdenv.lib.maintainers; [ joelmo ];
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e33bfa9dd17f..f53410f81a49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14963,6 +14963,8 @@ let
     inherit (gnome2) zenity;
   };
 
+  wineasio = callPackage ../misc/emulators/wine/wineasio.nix { };
+
   wmutils-core = callPackage ../tools/X11/wmutils-core { };
 
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
