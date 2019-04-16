From: "ikarulus" <github.ikarulus@zer.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluej-bin: init at 414
Date: Tue, 16 Apr 2019 13:43:17 +0000
Message-ID: <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
In-Reply-To: <59718@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718/commits/c4d895e304c1637a3cded33f5fe19c1fa502502c
X-GitHub-Login: cybre-finn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  4 +++
 .../editors/bluej-bin/default.nix             | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/bluej-bin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de8d00f94337..cf4a204d43a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1989,6 +1989,10 @@
     github = "Hodapp87";
     name = "Chris Hodapp";
   };
+  hochi = {
+    github = "h0chi";
+    name = "hochi";
+  };
   hrdinka = {
     email = "c.nix@hrdinka.at";
     github = "hrdinka";
diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
new file mode 100644
index 000000000000..eb80582d1405
--- /dev/null
+++ b/pkgs/applications/editors/bluej-bin/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, makeWrapper, unzip, jetbrains
+}:
+let
+  version = "414";
+in
+stdenv.mkDerivation {
+  name = "bluej-bin-${version}";
+  src = fetchurl {
+    url = "https://www.bluej.org/download/files/BlueJ-linux-${version}.deb";
+    sha512 = "c9c5c905d6dcf4388fe1423179be836ad8d35a4d197e53706a5764d9192c439aa60b80a28b87222b9f16ed1534d7a7768d924fc06ddd95107aea3cb00570c22a";
+  };
+
+  buildCommand = ''
+    # Unpack the original deb package and perform some path patching.
+    ar p $src data.tar.xz | tar xJ
+    patchShebangs .
+
+    # Copy to installation directory and create a wrapper capable of starting
+    # it.
+    mkdir -pv $out/
+    mv usr/* $out
+    cp -a usr $out
+    makeWrapper ${jetbrains.jdk}/bin/java $out/bin/bluej \
+      --add-flags "-Djavafx.embed.singleThread=true -Dawt.useSystemAAFontSettings=on -Xmx512M -cp \"$out/share/bluej/bluej.jar:${jetbrains.jdk}/lib/tools.jar\" bluej.Boot"
+  '';
+
+  buildInputs = [ makeWrapper unzip ];
+
+  meta = {
+    description = "A simple integrated development environment for Java";
+    homepage = "https://www.bluej.org/";
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with stdenv.lib.maintainers; [ hochi ];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc6801b563a5..1252af383442 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16617,9 +16617,11 @@ in
   bluefish = callPackage ../applications/editors/bluefish {
     gtk = gtk3;
   };
-
+  
   bluejeans = callPackage ../applications/networking/browsers/mozilla-plugins/bluejeans { };
 
+  bluej-bin = callPackage ../applications/editors/bluej-bin { };
+
   bluejeans-gui = callPackage ../applications/networking/instant-messengers/bluejeans {
     gconf = pkgs.gnome2.GConf;
     inherit (pkgs.xorg) libX11 libXrender libXtst libXdamage
