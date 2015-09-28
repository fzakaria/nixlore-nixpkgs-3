From: "Rongsong Shen" <shenrs@cn.ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add new version unison(2.48.3)
Date: Mon, 28 Sep 2015 08:09:54 +0000
Message-ID: <10113.patch.072fae3e89e8@nixpkgs.nixlore.dev>
In-Reply-To: <10113@nixpkgs.nixlore.dev>
References: <10113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10113/commits/072fae3e89e81f832cd94f244ac9295628061f37
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/unison/2.48.3.nix         | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/sync/unison/2.48.3.nix

diff --git a/pkgs/applications/networking/sync/unison/2.48.3.nix b/pkgs/applications/networking/sync/unison/2.48.3.nix
new file mode 100644
index 000000000000..475d0ae466c3
--- /dev/null
+++ b/pkgs/applications/networking/sync/unison/2.48.3.nix
@@ -0,0 +1,40 @@
+{stdenv, fetchurl, ocaml, lablgtk, fontschumachermisc, xset, makeWrapper, ncurses
+, enableX11 ? true}:
+
+stdenv.mkDerivation (rec {
+
+  name = "unison-2.48.3";
+  src = fetchurl {
+    url = "http://www.seas.upenn.edu/~bcpierce/unison/download/releases/stable/${name}.tar.gz";
+    sha256 = "10sln52rnnsj213jy3166m0q97qpwnrwl6mm529xfy10x3xkq3gl";
+  };
+
+  buildInputs = [ ocaml makeWrapper ncurses ];
+
+  preBuild = if enableX11 then ''
+    sed -i "s|\(OCAMLOPT=.*\)$|\1 -I $(echo "${lablgtk}"/lib/ocaml/*/site-lib/lablgtk2)|" Makefile.OCaml
+  '' else "";
+
+  makeFlags = "INSTALLDIR=$(out)/bin/" + (if enableX11 then " UISTYLE=gtk2" else "")
+    + (if ! ocaml.nativeCompilers then " NATIVE=false" else "");
+
+  preInstall = "mkdir -p $out/bin";
+
+  postInstall = if enableX11 then ''
+    for i in $(cd $out/bin && ls); do
+      wrapProgram $out/bin/$i \
+        --run "[ -n \"\$DISPLAY\" ] && (${xset}/bin/xset q | grep -q \"${fontschumachermisc}\" || ${xset}/bin/xset +fp \"${fontschumachermisc}/lib/X11/fonts/misc\")"
+    done
+  '' else "";
+
+  dontStrip = !ocaml.nativeCompilers;
+
+  meta = {
+    homepage = http://www.cis.upenn.edu/~bcpierce/unison/;
+    description = "Bidirectional file synchronizer";
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = with stdenv.lib.maintainers; [viric];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8aac94022903..b18d6bd8238a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11034,6 +11034,11 @@ let
     enableX11 = config.unison.enableX11 or true;
   };
 
+  unison_2_48_3 = callPackage ../applications/networking/sync/unison/2.48.3.nix {
+    inherit (ocamlPackages) lablgtk;
+    enableX11 = config.unison.enableX11 or true;
+  };
+
   uucp = callPackage ../tools/misc/uucp { };
 
   uvccapture = callPackage ../applications/video/uvccapture { };
