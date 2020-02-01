From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move expat where it belongs.
Date: Sat, 01 Feb 2020 18:59:20 +0000
Message-ID: <79032.patch.e782ffd6308c@nixpkgs.nixlore.dev>
In-Reply-To: <79032@nixpkgs.nixlore.dev>
References: <79032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79032/commits/e782ffd6308c274f9daed6214f781c8d285d1240
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sphinxsearch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
index 4248955f12f4..58a1314aa4d4 100644
--- a/pkgs/servers/search/sphinxsearch/default.nix
+++ b/pkgs/servers/search/sphinxsearch/default.nix
@@ -19,11 +19,11 @@ stdenv.mkDerivation {
   ];
 
   nativeBuildInputs = [
-    pkgconfig expat
+    pkgconfig
   ];
 
   buildInputs = [
-    mariadb zlib openssl
+    expat mariadb zlib openssl
   ];
 
   meta = {
