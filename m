From: "Jesse Wattenbarger" <jesse.j.wattenbarger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/compilers/dasm/default.nix
Date: Wed, 08 Apr 2020 17:12:45 +0000
Message-ID: <84739.patch.bd85e6cf1983@nixpkgs.nixlore.dev>
In-Reply-To: <84739@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739/commits/bd85e6cf198345cf5d62621bd69618dd887fef69
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/development/compilers/dasm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
index 914e95d43ffb..2cc33bc242c9 100644
--- a/pkgs/development/compilers/dasm/default.nix
+++ b/pkgs/development/compilers/dasm/default.nix
@@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
 		patchShebangs ./tests/
 	'';
 
-	checkTarget = "tests";
+	checkTarget = "test";
+	doCheck = true;
 
 	meta = with stdenv.lib; {
 		homepage = "https://dasm-assembler.github.io";
