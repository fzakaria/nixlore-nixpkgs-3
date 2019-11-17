From: "Viktor Vilhelm Sonesten" <tmplt@dragons.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gdb: prepend default safe paths
Date: Sun, 17 Nov 2019 17:58:50 +0000
Message-ID: <73574.patch.2c50bd398463@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574/commits/2c50bd398463bc2e67824dbf094b157b618e8623
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/development/tools/misc/gdb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index a4a753bd14bd..335699ee5600 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -8,7 +8,8 @@
 
 , pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin, python3 ? null
 , guile ? null
-, safePaths ? [ stdenv.cc.cc.lib ]
+# $debugdir:$datadir/auto-load are whitelisted by default by GDB
+, safePaths ? [ "$debugdir" "$datadir/auto-load" stdenv.cc.cc.lib ]
 
 }:
 
