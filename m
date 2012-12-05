From: "Allen Short" <ashort@mozilla.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] better syntax thanks to aszlig
Date: Wed, 05 Dec 2012 23:46:10 +0000
Message-ID: <207.patch.c6bf1f87f744@nixpkgs.nixlore.dev>
In-Reply-To: <207@nixpkgs.nixlore.dev>
References: <207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207/commits/c6bf1f87f74436ae927720b09815e702b6f9cae1
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql55/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/mysql55/default.nix b/pkgs/servers/sql/mysql55/default.nix
index 558c9925d113..81514494c078 100644
--- a/pkgs/servers/sql/mysql55/default.nix
+++ b/pkgs/servers/sql/mysql55/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
     sha256 = "13y7bhjmx4daidvyqjz88yffbswb6rc1khkmiqm896fx3lglkcpr";
   };
 
-  buildInputs = if stdenv.isDarwin
-    then [ cmake bison ncurses openssl readline zlib perl ]
-    else [ cmake bison ncurses openssl readline zlib ];
+  buildInputs = [ cmake bison ncurses openssl readline zlib ]
+     ++ stdenv.lib.optional stdenv.isDarwin perl;
+
 
   enableParallelBuilding = true;
 
