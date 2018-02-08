From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rename: nitpicks
Date: Thu, 08 Feb 2018 00:16:58 +0000
Message-ID: <34719.patch.d6904dddc346@nixpkgs.nixlore.dev>
In-Reply-To: <34719@nixpkgs.nixlore.dev>
References: <34719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34719/commits/d6904dddc346bf0774e4d4ac44e7a5b45fbb5964
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rename/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/rename/default.nix b/pkgs/tools/misc/rename/default.nix
index 5762ae7c780d..e30c2e89349d 100644
--- a/pkgs/tools/misc/rename/default.nix
+++ b/pkgs/tools/misc/rename/default.nix
@@ -9,11 +9,10 @@ buildPerlPackage rec {
     rev = "d46f1d0ced25dc5849acb5d5974a3e2e9d97d536";
     sha256 = "0qahs1cqfaci2hdf1xncrz4k0z5skkfr43apnm3kybs7za33apzw";
   };
-  outputs = [ "out" ];
-  meta = {
+  meta = with stdenv.lib; {
     description = "Rename files according to a Perl rewrite expression";
     homepage = http://search.cpan.org/~pederst/rename-1.9/bin/rename.PL;
-    maintainers = with stdenv.lib.maintainers; [ mkg ];
-    license = with stdenv.lib.licenses; [ gpl1Plus ];
+    maintainers = with maintainers; [ mkg ];
+    license = with licenses; [ gpl1Plus ];
   };
 }
