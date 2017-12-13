From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] haskell generic builder: broaden datadir removal from lib
Date: Wed, 13 Dec 2017 10:19:59 +0000
Message-ID: <32629.patch.68cc2a4386fe@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/68cc2a4386fed345fddcadfe1ff6b4743cab04da
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index fb3f8e6e5868..49fc45bfb627 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -487,7 +487,7 @@ stdenv.mkDerivation ({
     # *.conf, we have to also remove the data directory so that it
     # doesn't appear under data-dir field creating a cycle.
     if [ -d ${libDir} ]; then
-      find ${libDir}/ -type f -name '*.conf' -exec \
+      find ${libDir}/ -type f -exec \
         remove-references-to -t ${dataDir} "{}" \;
     fi
     ''}
