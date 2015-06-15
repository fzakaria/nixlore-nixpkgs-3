From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mariadb: Fix build on darwin
Date: Mon, 15 Jun 2015 14:29:56 +0000
Message-ID: <8347.patch.c986aba87763@nixpkgs.nixlore.dev>
In-Reply-To: <8347@nixpkgs.nixlore.dev>
References: <8347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8347/commits/c986aba87763d952ff8825776db8aa4f4178643c
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TokuDB is not supported and does not compile on darwin.

https://mariadb.com/kb/en/mariadb/enabling-tokudb/
https://github.com/Homebrew/homebrew/commit/a14984cd174fb01221a3cb3058732b4f4855e428

Setting '-Wno-error=cpp' causes errors:

    error: unknown warning option '-Werror=cpp' [-Werror,-Wunknown-warning-option]
---
 pkgs/servers/sql/mariadb/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 21ccd50e3ef5..e9d9f3fe3b95 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -49,9 +49,12 @@ stdenv.mkDerivation rec {
     "-DWITH_PARTITION_STORAGE_ENGINE=1"
     "-DWITHOUT_EXAMPLE_STORAGE_ENGINE=1"
     "-DWITHOUT_FEDERATED_STORAGE_ENGINE=1"
-  ] ++ stdenv.lib.optional stdenv.isDarwin "-DWITHOUT_OQGRAPH_STORAGE_ENGINE=1";
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    "-DWITHOUT_OQGRAPH_STORAGE_ENGINE=1"
+    "-DWITHOUT_TOKUDB=1"
+  ];
 
-  NIX_CFLAGS_COMPILE = "-Wno-error=cpp";
+  NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "" else "-Wno-error=cpp";
 
   enableParallelBuilding = true;
 
