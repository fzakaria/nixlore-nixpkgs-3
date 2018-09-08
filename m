From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] haskellPackages.tensorflow-mnist-input-data: link data files instead of copying
Date: Sat, 08 Sep 2018 22:12:20 +0000
Message-ID: <46402.patch.641025d410ec@nixpkgs.nixlore.dev>
In-Reply-To: <46402@nixpkgs.nixlore.dev>
References: <46402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46402/commits/641025d410ec7212996ba9d7cea4d12ce8218886
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents duplication in the nix store.
---
 pkgs/development/haskell-modules/configuration-tensorflow.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
index 10ee30d81c85..dedcaf0cbc76 100644
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ b/pkgs/development/haskell-modules/configuration-tensorflow.nix
@@ -86,7 +86,7 @@ in
         network-uri
       ];
       preConfigure = pkgs.lib.strings.concatStringsSep "\n" (
-          map (x: "cp ${x} data/$(stripHash ${x})") downloads
+          map (x: "ln -s ${x} data/$(stripHash ${x})") downloads
         );
       libraryHaskellDepends = [ base ];
       homepage = "https://github.com/tensorflow/haskell#readme";
