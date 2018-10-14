From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cython: patch to fix w/3.7 from upstream
Date: Sun, 14 Oct 2018 08:23:11 +0000
Message-ID: <48379.patch.d4220ced4b50@nixpkgs.nixlore.dev>
In-Reply-To: <48379@nixpkgs.nixlore.dev>
References: <48379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48379/commits/d4220ced4b502e6bd558c27ef9f596581bccd634
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Cython/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index 53e9ec270acf..627cfe04fc71 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -50,6 +50,13 @@ in buildPythonPackage rec {
 
   doCheck = !stdenv.isDarwin;
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/cython/cython/commit/eae37760bfbe19e7469aa41269480b84ce12b6cd.patch";
+      sha256 = "0irk53psrs05kzzlvbfv7s3q02x5lsnk5qrv0zd1ra3mw2sfyym6";
+    })
+  ];
+
   meta = {
     description = "An optimising static compiler for both the Python programming language and the extended Cython programming language";
     homepage = http://cython.org;
