From: "Wayne Scott" <wsc9tt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] attic: fix path to OPENSSL headers.
Date: Wed, 17 Dec 2014 21:57:21 +0000
Message-ID: <5374.patch.c1ff2d141f8f@nixpkgs.nixlore.dev>
In-Reply-To: <5374@nixpkgs.nixlore.dev>
References: <5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5374/commits/c1ff2d141f8f6b059928fe919d87d0d33ed9b132
X-GitHub-Login: wscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/attic/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/backup/attic/default.nix b/pkgs/tools/backup/attic/default.nix
index 13011a36bc49..76d2e4653f73 100644
--- a/pkgs/tools/backup/attic/default.nix
+++ b/pkgs/tools/backup/attic/default.nix
@@ -11,6 +11,10 @@ python3Packages.buildPythonPackage rec {
   buildInputs = with python3Packages;
     [ cython msgpack openssl acl ];
 
+  preConfigure = ''
+    export ATTIC_OPENSSL_PREFIX="${openssl}"
+  '';
+
   meta = with stdenv.lib; {
     description = "A deduplication backup program";
     homepage = "https://attic-backup.org";
