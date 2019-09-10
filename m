From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [win32] fix openssl
Date: Tue, 10 Sep 2019 03:28:32 +0000
Message-ID: <68398.patch.8b393304b190@nixpkgs.nixlore.dev>
In-Reply-To: <68398@nixpkgs.nixlore.dev>
References: <68398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68398/commits/8b393304b190bbc92d949585fdadae4e50b1cfc8
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 0b026ae75f4e..f8e6a730e25f 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -92,7 +92,7 @@ let
           rm "$out/lib/"*.a
       fi
 
-    '' +
+    '' + stdenv.lib.optionalString (!stdenv.targetPlatform.isWindows)
     ''
       mkdir -p $bin
       substituteInPlace $out/bin/c_rehash --replace ${buildPackages.perl} ${perl}
