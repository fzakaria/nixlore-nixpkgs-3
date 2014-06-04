From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix perl compilation
Date: Wed, 04 Jun 2014 09:52:37 +0000
Message-ID: <2823.patch.86e18c965f1f@nixpkgs.nixlore.dev>
In-Reply-To: <2823@nixpkgs.nixlore.dev>
References: <2823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2823/commits/86e18c965f1fd66f72bcadc065e6e5350f11ba0f
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index b7a27d4f478c..403bd91870de 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
       ''}
       
       ${optionalString stdenv.isCygwin ''
-        cp cygwin/cygwin{,.bak}
+        cp cygwin/cygwin.c{,.bak}
         echo "#define PERLIO_NOT_STDIO 0" > tmp
         cat tmp cygwin/cygwin.c.bak > cygwin/cygwin.c
       ''}
