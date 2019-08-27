From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3ql: clean up and fix
Date: Tue, 27 Aug 2019 03:19:38 +0000
Message-ID: <67541.patch.44433ab3ac59@nixpkgs.nixlore.dev>
In-Reply-To: <67541@nixpkgs.nixlore.dev>
References: <67541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67541/commits/44433ab3ac59817e284c029a9dcd22b33e432689
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clean up dependencies,
build for release,
fix tests,
fix `--systemd` option,
and fix `umount.s3ql`.
---
 pkgs/tools/backup/s3ql/default.nix | 36 +++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
index 346f8d279646..669e815cc353 100644
--- a/pkgs/tools/backup/s3ql/default.nix
+++ b/pkgs/tools/backup/s3ql/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, python3Packages, sqlite, which }:
+{ stdenv, fetchFromGitHub, python3Packages, psmisc, sqlite, utillinuxMinimal, which }:
 
 python3Packages.buildPythonApplication rec {
   pname = "s3ql";
@@ -11,25 +11,45 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1x0xj8clfs8fdczn8skc2wag5i4z47bsvlczn22iaf20hll1bb2w";
   };
 
-  checkInputs = [ which ] ++ (with python3Packages; [ cython pytest ]);
+  nativeBuildInputs = with python3Packages; [
+    cython
+  ];
+  buildInputs = [
+    sqlite
+  ];
+  checkInputs = with python3Packages; [
+    pytest
+  ] ++ [
+    which
+  ];
   propagatedBuildInputs = with python3Packages; [
-    sqlite apsw pycrypto requests defusedxml dugong llfuse
-    cython pytest pytest-catchlog google_auth google-auth-oauthlib
+    apsw
+    cryptography
+    defusedxml
+    dugong
+    google-auth-oauthlib
+    google_auth
+    llfuse
+    requests
+    systemd
+  ] ++ [
+    psmisc # `umount.s3ql` requires `fuser`
+    utillinuxMinimal.bin # `umount.s3ql` requires `umount`
   ];
 
   preBuild = ''
+    # http://www.rath.org/s3ql-docs/installation.html#installing-s3ql
+    rm ./MANIFEST.in # Build for release
     ${python3Packages.python.interpreter} ./setup.py build_cython build_ext --inplace
   '';
 
   checkPhase = ''
-    # Removing integration tests
-    rm tests/t{4,5,6}_*
-    pytest tests
+    HOME=$TMPDIR pytest tests
   '';
 
   meta = with stdenv.lib; {
     description = "A full-featured file system for online data storage";
-    homepage = "https://github.com/s3ql/s3ql/";
+    homepage = "https://github.com/s3ql/s3ql";
     license = licenses.gpl3;
     maintainers = with maintainers; [ rushmorem ];
     platforms = platforms.linux;
