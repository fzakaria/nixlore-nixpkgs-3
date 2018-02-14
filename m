From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Wed, 14 Feb 2018 21:54:07 +0000
Message-ID: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
In-Reply-To: <34980@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980/commits/622a3df21d3eb11e9a1b480844a2ba048b7f9ff1
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dkimpy/default.nix         | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
index 177e697aab9f..af37fe1be498 100644
--- a/pkgs/development/python-modules/dkimpy/default.nix
+++ b/pkgs/development/python-modules/dkimpy/default.nix
@@ -1,20 +1,17 @@
-{ stdenv, fetchurl, openssl, makeWrapper, buildPythonApplication
-, pytest, dnspython }:
+{ stdenv, fetchPypi, openssl, makeWrapper, buildPythonPackage
+, pytest, dnspython, pynacl, authres, python }:
 
-buildPythonApplication rec {
-  name = "${pname}-${version}";
+buildPythonPackage rec {
   pname = "dkimpy";
-  majorversion = "0.6";
-  minorversion = "2";
-  version = "${majorversion}.${minorversion}";
+  version = "0.7.1";
 
-  src = fetchurl {
-    url = "https://launchpad.net/${pname}/${majorversion}/${majorversion}.${minorversion}/+download/${name}.tar.gz";
-    sha256 = "1hagz8qk0v4ijfbcdq4z28bpgr2mkpr498z76i1vam2d50chmakl";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1d4hkviap5mv58nhmbqp5rmd86ah5r8nib8ni1k7abxx2bkbajzp";
   };
 
-  buildInputs = [ pytest ];
-  propagatedBuildInputs =  [ openssl dnspython ];
+  checkInputs = [ pytest ];
+  propagatedBuildInputs =  [ openssl dnspython pynacl authres ];
 
   patchPhase = ''
     substituteInPlace dknewkey.py --replace \
@@ -22,17 +19,18 @@ buildPythonApplication rec {
   '';
 
   checkPhase = ''
-    python ./test.py
+    ${python.interpreter} ./test.py
   '';
 
   postInstall = ''
-    mkdir -p $out/bin $out/libexec
-    mv $out/bin/*.py $out/libexec
-    makeWrapper "$out/libexec/dkimverify.py" $out/bin/dkimverify
-    makeWrapper "$out/libexec/dkimsign.py" $out/bin/dkimsign
-    makeWrapper "$out/libexec/arcverify.py" $out/bin/arcverify
-    makeWrapper "$out/libexec/arcsign.py" $out/bin/arcsign
-    makeWrapper "$out/libexec/dknewkey.py" $out/bin/dknewkey
+    rm $out/bin/*.pyc
+    pushd $out/bin
+    mv arcsign.py arcsign
+    mv arcverify.py arcverify
+    mv dkimsign.py dkimsign
+    mv dkimverify.py dkimverify
+    mv dknewkey.py dknewkey
+    popd
   '';
 
   meta = with stdenv.lib; {
