From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: disable parallel building
Date: Tue, 18 Jun 2019 01:44:15 +0000
Message-ID: <63398.patch.5ffa2313c1c6@nixpkgs.nixlore.dev>
In-Reply-To: <63398@nixpkgs.nixlore.dev>
References: <63398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63398/commits/5ffa2313c1c650dc6a23c798020e81147118008f
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #63157
---
 pkgs/development/libraries/sqlite/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index b2351a32fa63..0b144984f63d 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -71,7 +71,9 @@ stdenv.mkDerivation rec {
     sed -i $out/lib/libsqlite3.la -e "s/dependency_libs=.*/dependency_libs='''/"
   '';
 
-  enableParallelBuilding = true;
+  # Parallel building fails on 6c/12t Ryzen: https://github.com/NixOS/nixpkgs/issues/63157
+  enableParallelBuilding = false;
+
   doCheck = false; # fails to link against tcl
 
   meta = {
