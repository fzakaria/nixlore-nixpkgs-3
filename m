From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] haskellPackages.shh: Disable tests
Date: Mon, 25 May 2020 20:04:01 +0000
Message-ID: <88894.patch.6d8175075e1d@nixpkgs.nixlore.dev>
In-Reply-To: <88894@nixpkgs.nixlore.dev>
References: <88894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88894/commits/6d8175075e1dfc098b702260d6fc3afea59b6ab6
X-GitHub-Login: peti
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
