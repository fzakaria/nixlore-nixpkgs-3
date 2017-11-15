From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtetrinet: init at 0.7.11
Date: Wed, 15 Nov 2017 04:42:10 +0000
Message-ID: <31688.patch.fa20e7c6a212@nixpkgs.nixlore.dev>
In-Reply-To: <31688@nixpkgs.nixlore.dev>
References: <31688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31688/commits/fa20e7c6a212fea6d61c3cd9e767a07314b6ae57
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gtetrinet/default.nix | 47 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/games/gtetrinet/default.nix

diff --git a/pkgs/games/gtetrinet/default.nix b/pkgs/games/gtetrinet/default.nix
new file mode 100644
index 000000000000..a8695e54ad97
--- /dev/null
+++ b/pkgs/games/gtetrinet/default.nix
@@ -0,0 +1,47 @@
+{ fetchFromGitHub, stdenv
+, perl, perlPackages, gnome2, intltool, pkgconfig, autoconf, automake }:
+
+stdenv.mkDerivation {
+  name = "gtetrinet-0.7.11";
+
+  src = fetchFromGitHub {
+    owner = "GNOME";
+    repo = "gtetrinet";
+    rev = "6be3df83f3dc5c7cb966e6cd447182df01b93222";
+    sha256 = "1y05x8lfyxvkjg6c87cfd0xxmb22c88scx8fq3gah7hjy5i42v93";
+  };
+
+  buildInputs = [
+    perl
+    perlPackages.XMLParser
+    intltool
+    gnome2.libgnome
+    gnome2.libgnomeui
+    pkgconfig
+    autoconf
+    automake
+  ];
+
+  propagatedUserEnvPkgs = [ gnome2.GConf ];
+
+  preConfigure = ''
+    autoreconf --install --force --verbose
+    intltoolize --force
+  '';
+
+  postInstall = ''
+    mv "$out/games" "$out/bin"
+  '';
+
+  meta = {
+    description = "Client for Tetrinet, a multiplayer online Tetris game.";
+    longDescription = ''
+      GTetrinet is a client program for Tetrinet, a multiplayer tetris game
+      that is played over the internet.
+    '';
+    homepage = http://gtetrinet.sourceforge.net/;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.chris-martin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84d4b021a83a..af8be34937d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17857,6 +17857,8 @@ with pkgs;
 
   gogui = callPackage ../games/gogui {};
 
+  gtetrinet = callPackage ../games/gtetrinet { };
+
   gtypist = callPackage ../games/gtypist { };
 
   gzdoom = callPackage ../games/gzdoom { };
