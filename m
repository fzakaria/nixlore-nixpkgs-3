From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: use buildPythonApplication
Date: Thu, 27 Oct 2016 15:18:26 +0000
Message-ID: <19925.patch.cbc25e55068e@nixpkgs.nixlore.dev>
In-Reply-To: <19925@nixpkgs.nixlore.dev>
References: <19925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19925/commits/cbc25e55068eb61644deacdd4f9ff883140f064c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/duplicity/default.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index c63e6c515a51..4f5601501e94 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -3,8 +3,7 @@
 
 let
   version = "0.7.07.1";
-  inherit (python2Packages) boto cffi cryptography ecdsa enum idna ipaddress lockfile paramiko pyasn1 pycrypto python setuptools six;
-in stdenv.mkDerivation {
+in python2Packages.buildPythonApplication {
   name = "duplicity-${version}";
 
   src = fetchurl {
@@ -12,16 +11,21 @@ in stdenv.mkDerivation {
     sha256 = "594c6d0e723e56f8a7114d57811c613622d535cafdef4a3643a4d4c89c1904f8";
   };
 
-  installPhase = ''
-    python setup.py install --prefix=$out
+  postInstall = ''
     wrapProgram $out/bin/duplicity \
-      --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${idna}):$(toPythonPath ${cffi}):$(toPythonPath ${ipaddress}):$(toPythonPath ${pyasn1}):$(toPythonPath ${six}):$(toPythonPath ${enum}):$(toPythonPath ${setuptools}):$(toPythonPath ${cryptography}):$(toPythonPath ${pycrypto}):$(toPythonPath ${ecdsa}):$(toPythonPath ${paramiko}):$(toPythonPath ${boto}):$(toPythonPath ${lockfile})" \
       --prefix PATH : "${stdenv.lib.makeBinPath [ gnupg ncftp rsync ]}"
-    wrapProgram $out/bin/rdiffdir \
-      --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${idna}):$(toPythonPath ${cffi}):$(toPythonPath ${ipaddress}):$(toPythonPath ${pyasn1}):$(toPythonPath ${six}):$(toPythonPath ${enum}):$(toPythonPath ${setuptools}):$(toPythonPath ${cryptography}):$(toPythonPath ${pycrypto}):$(toPythonPath ${ecdsa}):$(toPythonPath ${paramiko}):$(toPythonPath ${boto}):$(toPythonPath ${lockfile})"
   '';
 
-  buildInputs = [ python librsync makeWrapper setuptools ];
+  buildInputs = [ librsync makeWrapper ];
+
+  # Inputs for tests. These are added to buildInputs when doCheck = true
+  checkInputs = with python2Packages; [ lockfile mock pexpect ];
+
+  # Many problematic tests
+  doCheck = false;
+
+  propagatedBuildInputs = with python2Packages; [ boto cffi cryptography ecdsa enum idna
+    ipaddress lockfile paramiko pyasn1 pycrypto six ];
 
   meta = {
     description = "Encrypted bandwidth-efficient backup using the rsync algorithm";
