From: "Demin Dmitriy" <demindf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strace: add stack trace support
Date: Wed, 21 Oct 2015 15:42:03 +0000
Message-ID: <10515.patch.384ee3240fe0@nixpkgs.nixlore.dev>
In-Reply-To: <10515@nixpkgs.nixlore.dev>
References: <10515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10515/commits/384ee3240fe0f09014d859927447061a01bf4b9b
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/strace/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
index 07e67b558d2f..70dd684be19e 100644
--- a/pkgs/development/tools/misc/strace/default.nix
+++ b/pkgs/development/tools/misc/strace/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, fetchurl, perl }:
+{ stdenv, fetchurl, perl, stacktraceSupport ? true, libunwind }:
+
+let optional = stdenv.lib.optional;
+    optionalString = stdenv.lib.optionalString;
+in
+
+assert stacktraceSupport -> libunwind != null;
 
 stdenv.mkDerivation rec {
   name = "strace-4.10";
@@ -10,6 +16,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl ];
 
+  buildInputs = optional stacktraceSupport libunwind;
+
+  configureFlags = ''
+    ${optionalString stacktraceSupport "--with-libunwind"}
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://strace.sourceforge.net/;
     description = "A system call tracer for Linux";
