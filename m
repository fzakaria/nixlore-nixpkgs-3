From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netrw: Allow to specify checksum hash library.
Date: Thu, 19 Jul 2012 23:54:50 +0000
Message-ID: <56.patch.8bd81bc3d619@nixpkgs.nixlore.dev>
In-Reply-To: <56@nixpkgs.nixlore.dev>
References: <56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56/commits/8bd81bc3d6191b8176f95dd68e9013bc8e02704a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within netrw the only checksum algorithm that is available is MD5. We thus make
it possible for users to override this, so algorithms from other libraries such
as OpenSSL and MHash can used.
---
 pkgs/tools/networking/netrw/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/netrw/default.nix b/pkgs/tools/networking/netrw/default.nix
index c90546393598..eb03377fc52f 100644
--- a/pkgs/tools/networking/netrw/default.nix
+++ b/pkgs/tools/networking/netrw/default.nix
@@ -1,9 +1,23 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl
+, checksumType ? "built-in"
+, libmhash ? null
+, openssl ? null
+}:
+
+assert checksumType == "mhash" -> libmhash != null;
+assert checksumType == "openssl" -> openssl != null;
 
 stdenv.mkDerivation rec {
   name = "netrw-${version}";
   version = "1.3.2";
 
+  configureFlags = [
+    "--with-checksum=${checksumType}"
+  ];
+
+  buildInputs = stdenv.lib.optional (checksumType == "mhash") libmhash
+             ++ stdenv.lib.optional (checksumType == "openssl") openssl;
+
   src = fetchurl {
     urls = [
       "http://mamuti.net/files/netrw/netrw-${version}.tar.bz2"
