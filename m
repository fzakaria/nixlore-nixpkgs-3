From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Changes the xmlto platforms to "unix".
Date: Mon, 25 Nov 2013 18:39:52 +0000
Message-ID: <1277.patch.5d2eeea8ad74@nixpkgs.nixlore.dev>
In-Reply-To: <1277@nixpkgs.nixlore.dev>
References: <1277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1277/commits/5d2eeea8ad74eba26d06a37e696e70f7d5f007ca
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xmlto compiles properly on Darwin.

git depends on xmlto to be installed.
---
 pkgs/tools/typesetting/xmlto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
index c72192317b77..1319e256edfe 100644
--- a/pkgs/tools/typesetting/xmlto/default.nix
+++ b/pkgs/tools/typesetting/xmlto/default.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage = https://fedorahosted.org/xmlto/;
 
     maintainers = [ ];
-    platforms = stdenv.lib.platforms.gnu;  # arbitrary choice
+    platforms = stdenv.lib.platforms.unix ;
   };
 }
