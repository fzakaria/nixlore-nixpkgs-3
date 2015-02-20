From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Made suggested changes to nkf package
Date: Fri, 20 Feb 2015 21:28:38 +0000
Message-ID: <6482.patch.3bfbed7535ba@nixpkgs.nixlore.dev>
In-Reply-To: <6482@nixpkgs.nixlore.dev>
References: <6482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6482/commits/3bfbed7535ba05507e3b9ba4607416850bcbdabe
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/nkf/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/nkf/default.nix b/pkgs/tools/text/nkf/default.nix
index 681cc5be37e4..31d58fbccc37 100644
--- a/pkgs/tools/text/nkf/default.nix
+++ b/pkgs/tools/text/nkf/default.nix
@@ -12,9 +12,10 @@ stdenv.mkDerivation rec {
   makeFlags = "prefix=\${out}";
 
   meta = {
-    description = "tool for converting encoding of Japanese text";
+    description = "Tool for converting encoding of Japanese text";
     homepage = "http://sourceforge.jp/projects/nkf/";
     license = stdenv.lib.licenses.zlib;
+    platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.auntie ];
   };
 }
