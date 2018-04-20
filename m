From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Haskell Packages: Use correct version of indexed-list-literals for vector-sized-1.0.0.0
Date: Fri, 20 Apr 2018 16:21:46 +0000
Message-ID: <39265.patch.5778c4150abd@nixpkgs.nixlore.dev>
In-Reply-To: <39265@nixpkgs.nixlore.dev>
References: <39265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39265/commits/5778c4150abd0212465420410ecce5f235c78059
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 21207f40d38e..1e993524b5ce 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1026,10 +1026,13 @@ self: super: {
   # This package refers to the wrong library (itself in fact!)
   vulkan = super.vulkan.override { vulkan = pkgs.vulkan-loader; };
 
+  vector-sized_1_0_0_0 = super.vector-sized_1_0_0_0.override {
+    indexed-list-literals = self.indexed-list-literals_0_2_0_0;
+  };
+
   # Both need a more up-to-date version
   hlint = super.hlint.override { extra = self.extra_1_6_6; };
   hoogle = super.hoogle.override { extra = self.extra_1_6_6; };
-
 }
 
 //
