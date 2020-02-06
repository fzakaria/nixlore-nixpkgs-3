From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pangox-compat: use pango 1.43.0
Date: Thu, 06 Feb 2020 20:09:39 +0000
Message-ID: <79385.patch.15db4872a338@nixpkgs.nixlore.dev>
In-Reply-To: <79385@nixpkgs.nixlore.dev>
References: <79385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79385/commits/15db4872a33845f5bec0e915e52c2a5743800ab3
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f87225c44534..05ab4a12ff81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11777,7 +11777,7 @@ in
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
-  pangox_compat = callPackage ../development/libraries/pangox-compat { };
+  pangox_compat = callPackage ../development/libraries/pangox-compat { pango = pango_1_43; };
 
   gdata-sharp = callPackage ../development/libraries/gdata-sharp { };
 
