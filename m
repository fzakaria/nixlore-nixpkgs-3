From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] go2nix: 1.1.0 -> 1.1.1
Date: Fri, 07 Oct 2016 10:09:33 +0000
Message-ID: <19321.patch.23e34fb71bc5@nixpkgs.nixlore.dev>
In-Reply-To: <19321@nixpkgs.nixlore.dev>
References: <19321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19321/commits/23e34fb71bc587db46f7f0b92a2eb38a2cf85e78
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit badd0ce218b6ed98972db2890f1cc53dabb4f430)
---
 pkgs/development/tools/go2nix/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/go2nix/default.nix b/pkgs/development/tools/go2nix/default.nix
index f12497eb78c6..5a77ec7eaa6a 100644
--- a/pkgs/development/tools/go2nix/default.nix
+++ b/pkgs/development/tools/go2nix/default.nix
@@ -3,7 +3,7 @@
 
 buildGoPackage rec {
   name = "go2nix-${version}";
-  version = "1.1.0";
+  version = "1.1.1";
   rev = "v${version}";
 
   goPackagePath = "github.com/kamilchm/go2nix";
@@ -12,7 +12,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "kamilchm";
     repo = "go2nix";
-    sha256 = "0asbbcyf1hh8khakych0y09rjarjiywr8pyy1v8ghpr1vvg43a09";
+    sha256 = "1idxgn9yf8shw4mq4d7rhf8fvb2s1lli4r4ck0h8ddf1s9q8p63s";
   };
 
   goDeps = ./deps.nix;
@@ -27,4 +27,11 @@ buildGoPackage rec {
   '';
 
   allowGoReference = true;
+
+  meta = with stdenv.lib; {
+    description = "Go apps packaging for Nix";
+    homepage = https://github.com/kamilchm/go2nix;
+    license = licenses.mit;
+    maintainers = with maintainers; [ kamilchm ];
+  };
 }
