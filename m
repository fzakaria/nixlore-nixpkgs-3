From: "Jonathan Curran" <joncfoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] purescript: fix build by overriding optparse-applicative dependency
Date: Wed, 29 Nov 2017 22:02:46 +0000
Message-ID: <32181.patch.7775a1a60ed1@nixpkgs.nixlore.dev>
In-Reply-To: <32181@nixpkgs.nixlore.dev>
References: <32181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32181/commits/7775a1a60ed1fd5472b180d7fc932ca70b07995d
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ada9a9e53902..6d6c38a2a771 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -453,8 +453,10 @@ self: super: {
   # https://github.com/basvandijk/threads/issues/10
   threads = dontCheck super.threads;
 
-  # https://github.com/purescript/purescript/pull/3041
-  purescript = doJailbreak super.purescript;
+  # https://github.com/NixOS/nixpkgs/issues/32138
+  purescript = super.purescript.overrideScope (self: super: {
+    optparse-applicative = self.optparse-applicative_0_14_0_0;
+  });
 
   # Missing module.
   rematch = dontCheck super.rematch;            # https://github.com/tcrayford/rematch/issues/5
