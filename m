From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] terminator: fix build and use buildPythonApplication
Date: Wed, 05 Oct 2016 15:05:43 +0000
Message-ID: <19263.patch.a18f9d2fe90b@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/a18f9d2fe90b52795257e2504df882c2ac2e4941
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/terminator/default.nix | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/terminator/default.nix b/pkgs/applications/misc/terminator/default.nix
index 7ca5f962403c..f18fcf7871c5 100644
--- a/pkgs/applications/misc/terminator/default.nix
+++ b/pkgs/applications/misc/terminator/default.nix
@@ -1,27 +1,27 @@
-{ stdenv, fetchurl, python, pygtk, notify, keybinder, vte, gettext, intltool
-, makeWrapper
+{ stdenv, fetchurl, buildPythonApplication, python2Packages, pango, notify, keybinder, vte, gettext, intltool, file
 }:
 
-stdenv.mkDerivation rec {
+buildPythonApplication rec {
   name = "terminator-${version}";
   version = "0.98";
-  
+
   src = fetchurl {
     url = "https://launchpad.net/terminator/trunk/${version}/+download/${name}.tar.gz";
     sha256 = "1h965z06dsfk38byyhnsrscd9r91qm92ggwgjrh7xminzsgqqv8a";
   };
-  
-  buildInputs = [
-    python pygtk notify keybinder vte gettext intltool makeWrapper
+
+  nativeBuildInputs = [ file ];
+
+  pythonPath = with python2Packages; [
+    pygtk pygobject vte keybinder notify gettext pango
   ];
 
-  installPhase = ''
-    python setup.py --without-icon-cache install --prefix="$out"
+  postPatch = ''
+    patchShebangs .
+  '';
 
-    for file in "$out"/bin/*; do
-        wrapProgram "$file" \
-            --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH"
-    done
+  checkPhase = ''
+    ./run_tests
   '';
 
   meta = with stdenv.lib; {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://gnometerminator.blogspot.no/p/introduction.html;
     license = licenses.gpl2;
-    maintainers = [ maintainers.bjornfor ];
+    maintainers = with maintainers; [ bjornfor globin ];
     platforms = platforms.linux;
   };
 }
