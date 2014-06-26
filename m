From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] jailbreak pipes-aeson which depends on pipes-bytestring == 2.0.* which is not available
Date: Thu, 26 Jun 2014 06:25:18 +0000
Message-ID: <3088.patch.86784cb7313d@nixpkgs.nixlore.dev>
In-Reply-To: <3088@nixpkgs.nixlore.dev>
References: <3088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3088/commits/86784cb7313d90fc86b38ce38cae8c0f369be038
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/pipes-binary/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/pipes-binary/default.nix b/pkgs/development/libraries/haskell/pipes-binary/default.nix
index e48ad2a96a48..060a70f16b8a 100644
--- a/pkgs/development/libraries/haskell/pipes-binary/default.nix
+++ b/pkgs/development/libraries/haskell/pipes-binary/default.nix
@@ -14,6 +14,7 @@ cabal.mkDerivation (self: {
     tastySmallcheck transformers
   ];
   doCheck = false;
+  jailbreak = true;
   meta = {
     homepage = "https://github.com/k0001/pipes-binary";
     description = "Encode and decode binary streams using the pipes and binary libraries";
