From: "John Ericson" <mail@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: Fix cross compilation
Date: Mon, 20 Aug 2018 08:07:48 +0000
Message-ID: <45370.patch.440ac01e5aa8@nixpkgs.nixlore.dev>
In-Reply-To: <45370@nixpkgs.nixlore.dev>
References: <45370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45370/commits/440ac01e5aa89ee9963d0bbde8165c8c293d1065
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b1548ce080b6f40db12bc88beea603c61463f8b5 dropped the C compiler prefix
---
 pkgs/servers/sql/postgresql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index aeab9f8332f5..bccd54ca4ba8 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -25,7 +25,7 @@ let
     NIX_CFLAGS_COMPILE = [ "-I${libxml2.dev}/include/libxml2" ];
 
     # Otherwise it retains a reference to compiler and fails; see #44767.  TODO: better.
-    preConfigure = "CC=cc";
+    preConfigure = "CC=${stdenv.cc.targetPrefix}cc";
 
     configureFlags = [
       "--with-openssl"
