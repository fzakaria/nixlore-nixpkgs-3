From: "Allen Short" <ashort@mozilla.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] only depend on perl on OSX
Date: Wed, 05 Dec 2012 23:46:09 +0000
Message-ID: <207.patch.b90b8f222ba4@nixpkgs.nixlore.dev>
In-Reply-To: <207@nixpkgs.nixlore.dev>
References: <207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207/commits/b90b8f222ba46709cb9b5d647ffcd2b066798135
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql55/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mysql55/default.nix b/pkgs/servers/sql/mysql55/default.nix
index 052e9dc41562..558c9925d113 100644
--- a/pkgs/servers/sql/mysql55/default.nix
+++ b/pkgs/servers/sql/mysql55/default.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
     sha256 = "13y7bhjmx4daidvyqjz88yffbswb6rc1khkmiqm896fx3lglkcpr";
   };
 
-  buildInputs = [ cmake bison ncurses openssl readline zlib perl ];
+  buildInputs = if stdenv.isDarwin
+    then [ cmake bison ncurses openssl readline zlib perl ]
+    else [ cmake bison ncurses openssl readline zlib ];
 
   enableParallelBuilding = true;
 
