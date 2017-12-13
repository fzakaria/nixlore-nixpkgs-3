From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] haskell generic builder: remove references only for .conf in libdir
Date: Wed, 13 Dec 2017 10:19:53 +0000
Message-ID: <32629.patch.49af79629d4c@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/49af79629d4c974bffc101155df55577def7537f
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 568068004bd0..86b9aa66a320 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -484,7 +484,7 @@ stdenv.mkDerivation ({
     # *.conf, we have to also remove the data directory so that it
     # doesn't appear under data-dir field creating a cycle.
     find ${libDir}/ -type f -exec echo Removing ${dataDir} refs from "{}" \;
-    find ${libDir}/ -type f -exec \
+    find ${libDir}/ -type f -name '*.conf -exec \
       remove-references-to -t ${dataDir} "{}" \;
     ''}
 
