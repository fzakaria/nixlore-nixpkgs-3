From: "Jonathan Curran" <joncfoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] Use override instead of overrideScope
Date: Fri, 01 Dec 2017 20:59:22 +0000
Message-ID: <32241.patch.75b79fb5dbec@nixpkgs.nixlore.dev>
In-Reply-To: <32241@nixpkgs.nixlore.dev>
References: <32241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32241/commits/75b79fb5dbec67a12124ca58a9ffd9fcaea7c373
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6d6c38a2a771..84df4d1f0c4d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -454,9 +454,9 @@ self: super: {
   threads = dontCheck super.threads;
 
   # https://github.com/NixOS/nixpkgs/issues/32138
-  purescript = super.purescript.overrideScope (self: super: {
+  purescript = super.purescript.override {
     optparse-applicative = self.optparse-applicative_0_14_0_0;
-  });
+  };
 
   # Missing module.
   rematch = dontCheck super.rematch;            # https://github.com/tcrayford/rematch/issues/5
