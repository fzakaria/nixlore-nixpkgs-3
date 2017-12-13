From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] haskell generic builder: add missing closing quote
Date: Wed, 13 Dec 2017 10:19:54 +0000
Message-ID: <32629.patch.e62a5a823ce4@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/e62a5a823ce4b9fcc50118626f87473cb24d1869
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 86b9aa66a320..2acbda46c688 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -484,7 +484,7 @@ stdenv.mkDerivation ({
     # *.conf, we have to also remove the data directory so that it
     # doesn't appear under data-dir field creating a cycle.
     find ${libDir}/ -type f -exec echo Removing ${dataDir} refs from "{}" \;
-    find ${libDir}/ -type f -name '*.conf -exec \
+    find ${libDir}/ -type f -name '*.conf' -exec \
       remove-references-to -t ${dataDir} "{}" \;
     ''}
 
