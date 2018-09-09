From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idrisPackages.lens: Mark as broken
Date: Sun, 09 Sep 2018 02:55:17 +0000
Message-ID: <46410.patch.92bce25ae42b@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410/commits/92bce25ae42b36f5c6a845195c88c36f6e05b589
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/lens.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/idris-modules/lens.nix b/pkgs/development/idris-modules/lens.nix
index 490fd7bd2ed0..56eed8f59c38 100644
--- a/pkgs/development/idris-modules/lens.nix
+++ b/pkgs/development/idris-modules/lens.nix
@@ -1,4 +1,5 @@
-{ build-idris-package
+{ stdenv
+, build-idris-package
 , fetchFromGitHub
 , bifunctors
 , lib
@@ -21,5 +22,6 @@ build-idris-package  {
     homepage = https://github.com/HuwCampbell/idris-lens;
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.brainrape ];
+    broken = stdenv.isDarwin;
   };
 }
