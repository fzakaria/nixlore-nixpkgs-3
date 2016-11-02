From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfjam: remove obsolete version
Date: Wed, 02 Nov 2016 09:33:30 +0000
Message-ID: <20077.patch.f00e28164b34@nixpkgs.nixlore.dev>
In-Reply-To: <20077@nixpkgs.nixlore.dev>
References: <20077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20077/commits/f00e28164b343606e514fd43cd5b225dd30cd6dd
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdfjam is included in texlive
fixes #19826
---
 pkgs/tools/typesetting/pdfjam/builder.sh  |  9 ---------
 pkgs/tools/typesetting/pdfjam/default.nix | 19 -------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 30 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/pdfjam/builder.sh
 delete mode 100644 pkgs/tools/typesetting/pdfjam/default.nix

diff --git a/pkgs/tools/typesetting/pdfjam/builder.sh b/pkgs/tools/typesetting/pdfjam/builder.sh
deleted file mode 100644
index 720ddeae78d9..000000000000
--- a/pkgs/tools/typesetting/pdfjam/builder.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-source $stdenv/setup
-
-tar zxvf $src
-
-mkdir -p $out/bin
-cp pdfjam/bin/* $out/bin
-
-mkdir -p $out/man/man1
-cp pdfjam/man1/* $out/man/man1
diff --git a/pkgs/tools/typesetting/pdfjam/default.nix b/pkgs/tools/typesetting/pdfjam/default.nix
deleted file mode 100644
index f8eafb221a32..000000000000
--- a/pkgs/tools/typesetting/pdfjam/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  name = "pdfjam-${version}";
-  version = "2.08";
-  url-version = stdenv.lib.replaceChars ["."] [""] version;
-
-  builder = ./builder.sh;
-
-  src = fetchurl {
-    url = "http://go.warwick.ac.uk/pdfjam/pdfjam_${url-version}.tgz";
-    sha256 = "1wy0xhcy27d7agby598s20ba48s4yg5qkzr6anc6q1xdryccacf7";
-  };
-
-  meta = with stdenv.lib; {
-    platforms = platforms.linux;
-    maintainers = [ maintainers.mornfall ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f72a57f9bb11..3b241dc23762 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3142,8 +3142,6 @@ in
 
   pdf2svg = callPackage ../tools/graphics/pdf2svg { };
 
-  pdfjam = callPackage ../tools/typesetting/pdfjam { };
-
   pdfmod = callPackage ../applications/misc/pdfmod { };
 
   jbig2enc = callPackage ../tools/graphics/jbig2enc { };
