From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] Palemoon 28.2.2 (from binary tarball)
Date: Sun, 23 Dec 2018 16:11:14 +0000
Message-ID: <52728.patch.55bdfa7368fc@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/55bdfa7368fc116276722fca31c2eb0884b90bfe
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/palemoon-bin/default.nix         | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/palemoon-bin/default.nix

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
new file mode 100644
index 000000000000..2d16d4e732ee
--- /dev/null
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -0,0 +1,80 @@
+{ stdenv, fetchurl }:
+
+let
+  palemoonPlatforms = {
+    "i686-linux" = "linux-i686";
+    "x86_64-linux" = "linux-x86_64";
+  };
+
+  arch = palemoonPlatforms.${stdenv.hostPlatform.system};
+
+in
+
+stdenv.mkDerivation rec {
+  name = "palemoon-bin-${version}";
+  version = "28.2.2";
+
+  src = fetchurl {
+    url = "https://linux.palemoon.org/datastore/release/palemoon-${version}.${arch}.tar.bz2";
+    sha256 = "f1a6a54238a658d645149736e21074c51a1c770ad0b084500b8489f807eb700d";
+  };
+  sourceRoot = ".";
+  unpackCmd = ''
+    cat "$src" | tar xj
+  '';
+
+  buildPhase = ":";   # nothing to build
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R palemoon/* $out/
+    ln -s $out/palemoon $out/bin/palemoon
+    __desktop_icon="[Desktop Entry]
+Version=1.0
+Name=Pale Moon Web Browser
+Comment=Browse the World Wide Web
+Keywords=Internet;WWW;Browser;Web;Explorer
+Exec=$out/bin/palemoon %u
+Terminal=false
+X-MultipleArgs=false
+Type=Application
+Icon=palemoon
+Categories=Network;WebBrowser;Internet
+MimeType=text/html;text/xml;application/xhtml+xml;application/xml;application/rss+xml;application/rdf+xml;image/gif;image/jpeg;image/png;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp;x-scheme-handler/chrome;video/webm;application/x-xpinstall;
+StartupNotify=true"
+    echo "$__desktop_icon" > $out/palemoon.desktop
+    chmod a+x $out/palemoon.desktop
+  '';
+
+  #preFixup = let
+  #  # we prepare our library path in the let clause to avoid it become part of the input of mkDerivation
+  #  libPath = lib.makeLibraryPath [
+  #    stdenv.cc.cc.lib  # libstdc++.so.6
+  #    freetype          # libfreetype.so.6
+  #  ];
+  #in ''
+  #  patchelf \
+  #    --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+  #    --set-rpath "${libPath}" \
+  #    $out/palemoon
+  #'';
+
+  meta = with stdenv.lib; {
+    description = "Palemoon, Goanna-based web browser";
+    longDescription = ''
+      Pale Moon is an Open Source, Goanna-based web browser focusing on
+      efficiency and customization.
+
+      Pale Moon offers you a browsing experience in a browser completely built
+      from its own, independently developed source that has been forked off from
+      Firefox/Mozilla code a number of years ago, with carefully selected
+      features and optimizations to improve the browser's stability and user
+      experience, while offering full customization and a growing collection of
+      extensions and themes to make the browser truly your own.
+    '';
+    homepage    = https://www.palemoon.org/;
+    license     = http://www.palemoon.org/licensing.shtml;
+    maintainers = with maintainers; [ rnhmjoj AndersonTorres ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 447dda793f42..812ebd86079c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18443,6 +18443,8 @@ with pkgs;
     stdenv = overrideCC stdenv gcc49;
   };
 
+  palemoon-bin = callPackage ../applications/networking/browsers/palemoon-bin {};
+
   pamix = callPackage ../applications/audio/pamix { };
 
   pamixer = callPackage ../applications/audio/pamixer { };
