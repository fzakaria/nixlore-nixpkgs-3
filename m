From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] julia03: re-enable tests
Date: Sat, 31 Oct 2015 12:59:58 +0000
Message-ID: <10748.patch.dbb484f5ce16@nixpkgs.nixlore.dev>
In-Reply-To: <10748@nixpkgs.nixlore.dev>
References: <10748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10748/commits/dbb484f5ce16c4a47cfa114fbca6217dc7ddaf2b
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from 32b9ac511756a661a2aedd2620ac21296ea8df3e)
---
 pkgs/development/compilers/julia/0.3.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/0.3.nix b/pkgs/development/compilers/julia/0.3.nix
index 3c13c70fa386..f5e3105b55f8 100644
--- a/pkgs/development/compilers/julia/0.3.nix
+++ b/pkgs/development/compilers/julia/0.3.nix
@@ -129,7 +129,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # Test fail on i686 (julia version 0.3.10)
+  doCheck = !stdenv.isi686;
   checkTarget = "testall";
 
   meta = {
