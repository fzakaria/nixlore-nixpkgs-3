From: "Ji-Haeng Huh" <jihaeng.huh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] a minor fix: lib.optional -> optionals
Date: Fri, 07 Oct 2016 16:03:20 +0000
Message-ID: <19332.patch.ca70b671a295@nixpkgs.nixlore.dev>
In-Reply-To: <19332@nixpkgs.nixlore.dev>
References: <19332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19332/commits/ca70b671a29501cf37a0b2186fa00a3ed576264c
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/bup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index a5b225f0996c..075f1653adf8 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
       --prefix PYTHONPATH : ${concatStringsSep ":" (map (x: "$(toPythonPath ${x})")
         (with pythonPackages;
          [ setuptools tornado ]
-         ++ stdenv.lib.optional (!stdenv.isDarwin) [ pyxattr pylibacl fuse ]))}
+         ++ stdenv.lib.optionals (!stdenv.isDarwin) [ pyxattr pylibacl fuse ]))}
   '';
 
   meta = {
