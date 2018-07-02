From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] idrisPackages: install docs
Date: Mon, 02 Jul 2018 04:49:08 +0000
Message-ID: <42861.patch.7ec54c61b7db@nixpkgs.nixlore.dev>
In-Reply-To: <42861@nixpkgs.nixlore.dev>
References: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861/commits/7ec54c61b7db2aba29fa03a69ce88900465eb9d5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/build-idris-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index 0416e76afa9e..9378acb12a39 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation ({
 
   installPhase = ''
     ${idris-with-packages}/bin/idris --install *.ipkg --ibcsubdir $out/libs
+    IDRIS_DOC_PATH=$out/doc ${idris-with-packages}/bin/idris --installdoc *.ipkg
   '';
 
   buildInputs = [ gmp ] ++ extraBuildInputs;
