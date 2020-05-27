From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.shh: Disable tests
Date: Wed, 27 May 2020 01:51:38 +0000
Message-ID: <89001.patch.feb3b2d55bc7@nixpkgs.nixlore.dev>
In-Reply-To: <89001@nixpkgs.nixlore.dev>
References: <89001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89001/commits/feb3b2d55bc7d47ff1647119dd9f837e98608d66
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5bf21e1d1d0a..b983fbf9f65a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -769,4 +769,7 @@ self: super: builtins.intersectAttrs super {
     doCheck = false;
   });
 
+  # Tests disabled as recommended at https://github.com/luke-clifton/shh/issues/39
+  shh = dontCheck super.shh;
+
 }
