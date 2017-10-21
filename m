From: "Badi Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unified-remote: init at 3.6.0.745
Date: Sat, 21 Oct 2017 22:19:57 +0000
Message-ID: <30668.patch.cc134420bee1@nixpkgs.nixlore.dev>
In-Reply-To: <30668@nixpkgs.nixlore.dev>
References: <30668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30668/commits/cc134420bee1a065668b028e2ffeb00f1294238d
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unified-remote/default.nix | 74 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/servers/unified-remote/default.nix

diff --git a/pkgs/servers/unified-remote/default.nix b/pkgs/servers/unified-remote/default.nix
new file mode 100644
index 000000000000..bcd14c571cf1
--- /dev/null
+++ b/pkgs/servers/unified-remote/default.nix
@@ -0,0 +1,74 @@
+{ pkgs
+, stdenv
+, dpkg
+, patchelf
+, makeWrapper
+, fetchurl
+, bluez
+, libX11
+, libXtst
+
+# Unified Remote's download page only provides the latest.
+#
+#  Pass in the version and sha256 to allow easy overriding on updates
+#  without waiting for nixpkgs to propagate the changes.
+, pkgVersion ? "3.6.0.745"
+, pkgSha256 ? "92c1c8828bc9337fa84036cda8a880ed913b81e12a10a8835d034367af2f75a6"
+
+, ... }:
+
+
+assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
+
+let
+  arch = if stdenv.system == "i686-linux"
+    then "x86"
+    else "x64";
+in
+
+stdenv.mkDerivation {
+  name = "unified-remote-${pkgVersion}";
+  src = fetchurl {
+    url = "https://www.unifiedremote.com/download/linux-${arch}-deb";
+    sha256 = pkgSha256;
+  };
+
+  nativeBuildInputs = [ dpkg patchelf makeWrapper ];
+  buildInputs = [ bluez libX11 ];
+
+  buildCommand = ''
+    mkdir -p $out
+    dpkg -x $src $out
+    mv $out/opt/urserver $out/bin
+    rmdir $out/opt
+    mv $out/bin/urserver-autostart.desktop $out/usr/share/applications
+
+    for name in urserver urserver-autostart; do
+      path=$out/usr/share/applications/$name.desktop
+      substituteInPlace "$path" --replace /opt/urserver $out/bin
+    done
+
+    patchelf \
+      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $out/bin/urserver
+
+    mkdir $out/lib
+
+    ln -s "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ]}/libstdc++.so.6" $out/lib/
+    ln -s "${stdenv.lib.makeLibraryPath [ bluez ]}/libbluetooth.so.3" $out/lib/
+    ln -s "${stdenv.lib.makeLibraryPath [ libX11 ]}/libX11.so.6" $out/lib
+    ln -s "${stdenv.lib.makeLibraryPath [ libXtst ]}/libXtst.so.6" $out/lib
+
+    wrapProgram $out/bin/urserver --prefix LD_LIBRARY_PATH : $out/lib
+
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.unifiedremote.com;
+    description = "Turn your smartphone into a universal remote control";
+    license = licenses.unfree;
+    maintainers = [ maintainers.badi ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a961dd1ce00..810c66ce268d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12011,6 +12011,8 @@ with pkgs;
 
   unifi = callPackage ../servers/unifi { };
 
+  unified-remote = callPackage ../servers/unified-remote {};
+
   virtuoso6 = callPackage ../servers/sql/virtuoso/6.x.nix { };
 
   virtuoso7 = callPackage ../servers/sql/virtuoso/7.x.nix { };
