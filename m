From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmlxx: move glibmm to propagatedBuildInputs
Date: Tue, 19 Sep 2017 18:16:40 +0000
Message-ID: <29570.patch.367e30b8f3c7@nixpkgs.nixlore.dev>
In-Reply-To: <29570@nixpkgs.nixlore.dev>
References: <29570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29570/commits/367e30b8f3c71852a6cdc70e5612fb5b93dda06c
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlxx/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
index 65e10c5a3995..23b36db8fe10 100644
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ b/pkgs/development/libraries/libxmlxx/default.nix
@@ -12,9 +12,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig perl ];
 
-  buildInputs = [ glibmm ];
-
-  propagatedBuildInputs = [ libxml2 ];
+  propagatedBuildInputs = [ libxml2 glibmm ];
 
   meta = with stdenv.lib; {
     homepage = http://libxmlplusplus.sourceforge.net/;
