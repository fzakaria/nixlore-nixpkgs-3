From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] franz: init at 4.0.4
Date: Mon, 03 Oct 2016 13:41:36 +0000
Message-ID: <19197.patch.756fece17dfe@nixpkgs.nixlore.dev>
In-Reply-To: <19197@nixpkgs.nixlore.dev>
References: <19197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19197/commits/756fece17dfe1f6247b6efd794465aa27cdcf7ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/franz/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/franz/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
new file mode 100644
index 000000000000..71b5aaafaae6
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/franz/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl
+, xorg, gtk2, atk, glib, pango, gdk_pixbuf, cairo, freetype, fontconfig
+, gnome2, dbus, nss, nspr, alsaLib, cups, expat, udev, libnotify }:
+
+stdenv.mkDerivation rec {
+  version = "4.0.4";
+  name = "franz-${version}";
+  src = fetchurl {
+    url = "https://github.com/meetfranz/franz-app/releases/download/4.0.4/Franz-linux-x64-${version}.tgz";
+    sha256 = "0ssym0jfrig474g6j67g1jfybjkxnyhbqqjvrs8z6ihwlyd3rrk5";
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  deps = with xorg; [
+   gtk2 atk glib pango gdk_pixbuf cairo freetype fontconfig dbus
+   libXi libXcursor libXdamage libXrandr libXcomposite libXext libXfixes
+   libXrender libX11 libXtst libXScrnSaver gnome2.GConf nss nspr alsaLib
+   cups expat stdenv.cc.cc
+
+   udev libnotify
+  ];
+
+  unpackPhase = ''
+    tar xzf $src
+  '';
+
+  installPhase = ''
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" Franz
+    patchelf --set-rpath "$out/share/franz:${stdenv.lib.makeLibraryPath deps}" Franz
+
+    mkdir -p $out/bin $out/share/franz
+    cp -r * $out/share/franz
+    ln -s $out/share/franz/Franz $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A free messaging app that combines chat & messaging services into one application";
+    homepage = http://meetfranz.com;
+    license = licenses.free;
+    platforms = ["x86_64-linux"];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccadebde527b..8ac467b9960d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1680,6 +1680,8 @@ in
 
   fprint_demo = callPackage ../tools/security/fprint_demo { };
 
+  franz = callPackage ../applications/networking/instant-messengers/franz { };
+
   freeipmi = callPackage ../tools/system/freeipmi {};
 
   freetalk = callPackage ../applications/networking/instant-messengers/freetalk { };
