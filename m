From: "Judah Jacobson" <judah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove unused `local` command.
Date: Sun, 07 May 2017 23:41:50 +0000
Message-ID: <25602.patch.3ef04024d914@nixpkgs.nixlore.dev>
In-Reply-To: <25602@nixpkgs.nixlore.dev>
References: <25602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25602/commits/3ef04024d9144804421d442cbe888776c408bc88
X-GitHub-Login: judah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 65569dfb9ba1..653e5cd245ca 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -236,7 +236,6 @@ stdenv.mkDerivation ({
     # libraries) from all the dependencies.
     local dynamicLinksDir="$out/lib/links"
     mkdir -p $dynamicLinksDir
-    local foundDylib=false
     for d in $(grep dynamic-library-dirs $packageConfDir/*|awk '{print $2}'); do
       ln -s $d/*.dylib $dynamicLinksDir
     done
