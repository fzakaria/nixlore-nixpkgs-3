From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] New maintainer (me) uploaded patched package
Date: Tue, 31 Dec 2013 09:43:39 +0000
Message-ID: <1436.patch.88c2fd564aab@nixpkgs.nixlore.dev>
In-Reply-To: <1436@nixpkgs.nixlore.dev>
References: <1436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1436/commits/88c2fd564aab672f3724660100b857f81f9a5fb7
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/happstack/happstack-fastcgi.nix  | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix b/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix
index f0125b962dde..858512e9add1 100644
--- a/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix
+++ b/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix
@@ -2,15 +2,9 @@
 
 cabal.mkDerivation (self: {
   pname = "happstack-fastcgi";
-  version = "0.1.4";
-  sha256 = "0jgrwvqlskphp0ixvyvg09d7xfm1brxyjr4dlaq235n6v7f0kvmb";
+  version = "0.1.5";
+  sha256 = "0rvb041nx2f8azvfy1yysisjqrmsfbxnccn992v5q7zhlglcvj8h";
   buildDepends = [ cgi fastcgi happstackServer mtl utf8String ];
-  patches = [ ./HttpVersion.patch ];
-  /*patchPhase = ''*/
-    /*substituteInPlace src/Happstack/Server/FastCGI.hs --replace "Happstack.Server.HTTP.Types" "Happstack.Server.Types" \*/
-        /*--replace "*/
-
-    /*'';*/
   meta = {
     description = "Happstack extension for use with FastCGI";
     license = self.stdenv.lib.licenses.bsd3;
