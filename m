From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] friday-juicypixels: disable tests
Date: Sun, 19 Mar 2017 21:28:45 +0000
Message-ID: <24078.patch.bd9bb45e33d9@nixpkgs.nixlore.dev>
In-Reply-To: <24078@nixpkgs.nixlore.dev>
References: <24078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24078/commits/bd9bb45e33d9eefc7a74ea8499d63cededf5c490
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tarball from
https://hackage.haskell.org/package/friday-juicypixels-0.1.2/friday-juicypixels-0.1.2.tar.gz
does not include the test/rgha8.png file, which causes the test code to fail
---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0c70f42b65f9..4af04cfabf74 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -66545,6 +66545,7 @@ self: {
        testHaskellDepends = [
          base bytestring file-embed friday hspec JuicyPixels
        ];
+       doCheck = false; #tarball from hackage does not include test/rgba8.png
        homepage = "https://github.com/TomMD/friday-juicypixels";
        description = "Converts between the Friday and JuicyPixels image types";
        license = stdenv.lib.licenses.bsd3;
