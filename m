From: "Diego Zamboni" <diego@zzamboni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use version 0.10 and not 0.10.1, which is not officially released yet
Date: Wed, 20 Sep 2017 09:36:41 +0000
Message-ID: <29587.patch.6620e15b8ab1@nixpkgs.nixlore.dev>
In-Reply-To: <29587@nixpkgs.nixlore.dev>
References: <29587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29587/commits/6620e15b8ab1b54d0134c2d590f0d949824d74a7
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/elvish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index e437a68c0d1a..8a7d49710125 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "elvish-${version}";
-  version = "0.10.1";
+  version = "0.10";
 
   postInstall = stdenv.lib.optionalString (stdenv.isDarwin) ''
     install_name_tool -delete_rpath $out/lib $bin/bin/elvish
@@ -14,7 +14,7 @@ buildGoPackage rec {
     repo = "elvish";
     owner = "elves";
     rev = version;
-    sha256 = "1xfimsi8piaw42w9dnzfhimix9rz1bygx6m1csign6h4n4b70rr8";
+    sha256 = "0v6byd81nz0fbd3sdlippi1jn1z3gbqc2shnr7akd1n6k9259vrj";
   };
 
   meta = with stdenv.lib; {
