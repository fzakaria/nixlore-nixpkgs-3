From: "Marko Durkovic" <marko@miding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/41] cygwin: Use makeFlags var in zip
Date: Tue, 26 May 2015 10:35:28 +0000
Message-ID: <8003.patch.e5257409cdd3@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/e5257409cdd35f720bf8374db9abd0acffd82866
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/zip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/zip/default.nix b/pkgs/tools/archivers/zip/default.nix
index 7f578eba39f6..1e78f5502b00 100644
--- a/pkgs/tools/archivers/zip/default.nix
+++ b/pkgs/tools/archivers/zip/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     sha256 = "0sb3h3067pzf3a7mlxn1hikpcjrsvycjcnj9hl9b1c3ykcgvps7h";
   };
 
-  buildFlags="-f unix/Makefile ${if stdenv.isCygwin then "cygwin" else "generic"}";
+  makeFlags="-f unix/Makefile ${if stdenv.isCygwin then "cygwin" else "generic"}";
 
   installFlags="-f unix/Makefile prefix=$(out) INSTALL=cp";
 
