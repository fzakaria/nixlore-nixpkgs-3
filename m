From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uniutils: init @ 2.27
Date: Sun, 19 Apr 2020 09:07:38 +0000
Message-ID: <85540.patch.909d631c8824@nixpkgs.nixlore.dev>
In-Reply-To: <85540@nixpkgs.nixlore.dev>
References: <85540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85540/commits/909d631c88242faa91ef7b3351e000031178d410
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Present in 9 repo's at the time of writing:
https://repology.org/project/uniutils/versions
---
 pkgs/tools/text/uniutils/default.nix | 63 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/tools/text/uniutils/default.nix

diff --git a/pkgs/tools/text/uniutils/default.nix b/pkgs/tools/text/uniutils/default.nix
new file mode 100644
index 000000000000..c1c9afd8c6b6
--- /dev/null
+++ b/pkgs/tools/text/uniutils/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchurl, makeWrapper, ascii2binary, unicode-character-database }:
+
+stdenv.mkDerivation rec {
+  pname = "uniutils";
+  version = "2.27";
+
+  src = fetchurl {
+    # The "normal" url gives a 404.
+    # url = "https://billposer.org/Software/Downloads/${pname}-${version}.tar.bz2"
+    # Use Debian's mirror instead:
+    url = "mirror://debian/pool/main/u/${pname}/${pname}_${version}.orig.tar.gz";
+    sha256 = "15hmlsfwicdsqniqap0gz7dbv7a7bl9pkxhh0pkalrrsb8hsjqn6";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  # Patching logic adapted from the AUR package:
+  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=uniutils
+  postPatch = ''
+    UNICODE="${unicode-character-database}/share/unicode/"
+
+    # update the UCD
+    gawk -f ./genunames.awk \
+      $UNICODE/UnicodeData.txt > unames.c
+
+    # update the blocks
+    sed -i -e '
+      /#include "unirange.h"/ a #include "blocks.c"
+      /struct cr Range_Table/,/^};/ d
+    ' unirange.c
+    gawk -F'[;.].? *' '
+      BEGIN { print "struct cr Range_Table[] = {" }
+      END { print "};" }
+      /^[0-9A-F]/ { print "{0x"$1",0x"$2",\""$3"\"}," }
+    ' $UNICODE/Blocks.txt > blocks.c
+  '';
+
+  configurePhase = ''
+    ./configure --prefix=$out
+  '';
+
+  buildPhase = ''
+    make
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/utf8lookup" \
+      --prefix PATH ":" ${ascii2binary}/bin:$out/bin
+  '';
+
+  testPhase = ''
+    cd $src
+    make test
+  '';
+
+  outputs = [ "out" "man" ];
+
+  meta = with stdenv.lib; {
+    description = "A set of programs for manipulating and analyzing Unicode text";
+    homepage = "https://www.billposer.org/software.html";
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7b23a56233f..e4a305ffb64c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3560,6 +3560,8 @@ in
 
   uni2ascii = callPackage ../tools/text/uni2ascii { };
 
+  uniutils = callPackage ../tools/text/uniutils { };
+
   galculator = callPackage ../applications/misc/galculator {
     gtk = gtk3;
   };
