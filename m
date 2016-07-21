From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weighttp: 0.3 -> 0.4
Date: Thu, 21 Jul 2016 13:29:48 +0000
Message-ID: <17149.patch.8859fd948ad2@nixpkgs.nixlore.dev>
In-Reply-To: <17149@nixpkgs.nixlore.dev>
References: <17149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17149/commits/8859fd948ad2acbbc56412a39e8c9db7496abe68
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cgit doesn't generate stable archives, so the SHA changed when there
was a commit earlier this year. Using fetchgit in hopes of stabilizing
the checked out sha.
---
 pkgs/tools/networking/weighttp/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/weighttp/default.nix b/pkgs/tools/networking/weighttp/default.nix
index 3bf23275a180..cc0cc620d27d 100644
--- a/pkgs/tools/networking/weighttp/default.nix
+++ b/pkgs/tools/networking/weighttp/default.nix
@@ -1,9 +1,12 @@
-{ stdenv, fetchurl, python, libev}:
-stdenv.mkDerivation {
-  name = "weighttp-0.3";
-  src = fetchurl {
-    url = http://cgit.lighttpd.net/weighttp.git/snapshot/weighttp-0.3.tar.gz;
-    sha256 = "0gl83vnip3nj7fdgbwqkmrx7kxp51sri9jfiwd04q9iz8f9bsmz5";
+{ stdenv, fetchgit, python, libev}:
+stdenv.mkDerivation rec {
+  name = "weighttp-${version}";
+  version = "0.4";
+
+  src = fetchgit {
+    url = https://git.lighttpd.net/weighttp.git;
+    rev = "refs/tags/weighttp-${version}";
+    sha256 = "14yjmdx9p8g8c3zlrx5qid8k156lsagfwhl3ny54162nxjf7kzgr";
   };
 
   buildInputs = [ python libev ];
