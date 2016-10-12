From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile: add libiconv as buildInput on darwin
Date: Wed, 12 Oct 2016 18:08:30 +0000
Message-ID: <19492.patch.99855078afa7@nixpkgs.nixlore.dev>
In-Reply-To: <19492@nixpkgs.nixlore.dev>
References: <19492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19492/commits/99855078afa76c1c95c44b863acab3f73b48654f
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
index 8679c7122c9b..496542452540 100644
--- a/pkgs/development/interpreters/guile/default.nix
+++ b/pkgs/development/interpreters/guile/default.nix
@@ -1,5 +1,9 @@
-{ fetchurl, stdenv, libtool, readline, gmp, pkgconfig, boehmgc, libunistring
-, libffi, gawk, makeWrapper, coverageAnalysis ? null, gnu ? null }:
+{ fetchurl, stdenv, libtool, readline, gmp, pkgconfig
+, boehmgc, libunistring, libffi, gawk, makeWrapper
+, coverageAnalysis ? null
+, gnu ? null
+, libiconv # darwin
+}:
 
 # Do either a coverage analysis build or a standard build.
 (if coverageAnalysis != null
@@ -15,7 +19,9 @@
   };
 
   nativeBuildInputs = [ makeWrapper gawk pkgconfig ];
-  buildInputs = [ readline libtool libunistring libffi ];
+  buildInputs = [ readline libtool libunistring libffi ]
+    ++ stdenv.lib.optional stdenv.isDarwin libiconv;
+
   propagatedBuildInputs = [ gmp boehmgc ]
 
     # XXX: These ones aren't normally needed here, but since
