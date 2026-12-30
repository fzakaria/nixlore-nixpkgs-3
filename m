From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] hercules-ci-*: build with nix 2.35
Date: Wed, 30 Dec 2026 17:16:37 +0000
Message-ID: <609506.patch.78d129755a4c@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/78d129755a4ce533bba7ee4e9c847c530b735f55
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5787ddabe4ad..21e405644a77 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1901,7 +1901,7 @@ builtins.intersectAttrs super {
     overrideCabal
       (old: {
         passthru = old.passthru or { } // {
-          nixPackage = pkgs.nixVersions.nix_2_34;
+          nixPackage = pkgs.nixVersions.nix_2_35;
         };
       })
       (
