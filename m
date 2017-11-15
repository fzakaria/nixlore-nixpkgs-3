From: "Thomas Friese" <tasmo@tasmo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/74] newsboat: init at r2.10.1
Date: Wed, 15 Nov 2017 22:47:08 +0000
Message-ID: <31719.patch.5aa726812812@nixpkgs.nixlore.dev>
In-Reply-To: <31719@nixpkgs.nixlore.dev>
References: <31719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31719/commits/5aa72681281259e08ce429d8e9ae100c97bc933d
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because [Newsbeuter is not actively maintained](https://github.com/akrennmair/newsbeuter/#abandoned-an-actively-maintained-fork-is-available-in-newsboat-repo) anymore
---
 lib/maintainers.nix                           |  1 +
 .../feedreaders/newsboat/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/networking/feedreaders/newsboat/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 01e56168140a..da064cfe5c63 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -622,6 +622,7 @@
   taktoa = "Remy Goldschmidt <taktoa@gmail.com>";
   taku0 = "Takuo Yonezawa <mxxouy6x3m_github@tatapa.org>";
   tari = "Peter Marheine <peter@taricorp.net>";
+  tasmo = "Thomas Friese <tasmo@tasmo.de>";
   tavyc = "Octavian Cerna <octavian.cerna@gmail.com>";
   TealG = "Teal Gaure <~@Teal.Gr>";
   teh = "Tom Hunger <tehunger@gmail.com>";
diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
new file mode 100644
index 000000000000..5773dd91d477
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/newsboat/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, sqlite, curl, pkgconfig, libxml2, stfl, json-c-0-11, ncurses
+, gettext, asciidoc, libiconv, makeWrapper, perl, fetchpatch }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "newsboat";
+  version = "r2.10.1";
+
+  src = fetchurl {
+    url = "https://github.com/newsboat/${pname}/archive/${version}.tar.gz";
+    sha256 = "82d5e3e2a6dab845aac0bf72580f46c2756375d49214905a627284e5bc32e327";
+  };
+
+  buildInputs
+    = [ pkgconfig sqlite curl libxml2 stfl json-c-0-11 ncurses gettext asciidoc perl libiconv ]
+      ++ stdenv.lib.optional stdenv.isDarwin makeWrapper;
+
+  preBuild = ''
+    sed -i -e 107,112d config.sh
+    sed -i "1 s%^.*$%#!${perl}/bin/perl%" txt2h.pl
+    export LDFLAGS=-lncursesw
+  '';
+
+  installFlags = [ "DESTDIR=$(out)" "prefix=" ];
+
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    for prog in $out/bin/*; do
+      wrapProgram "$prog" --prefix DYLD_LIBRARY_PATH : "${stfl}/lib"
+    done
+  '';
+
+  meta = {
+    homepage    = https://newsboat.org/;
+    description = "A fork of Newsbeuter, an RSS/Atom feed reader for the text console. The only difference is that Newsboat is actively maintained while Newsbeuter isn't";
+    maintainers = with stdenv.lib.maintainers; [ tasmo ];
+    license     = stdenv.lib.licenses.mit;
+    platforms   = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b7e451e12e4..e56ae0e395b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3541,6 +3541,8 @@ with pkgs;
 
   newsbeuter = callPackage ../applications/networking/feedreaders/newsbeuter { };
 
+  newsboat = callPackage ../applications/networking/feedreaders/newsboat { };
+
   nextcloud = callPackage ../servers/nextcloud { };
 
   nextcloud-client = libsForQt56.callPackage ../applications/networking/nextcloud-client { };
