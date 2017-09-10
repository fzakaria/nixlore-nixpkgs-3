From: "Falco Peijnenburg" <falco@lumiguide.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.wai-secure-cookies: Fixed build
Date: Sun, 10 Sep 2017 10:10:54 +0000
Message-ID: <29189.patch.1fc96928f3cf@nixpkgs.nixlore.dev>
In-Reply-To: <29189@nixpkgs.nixlore.dev>
References: <29189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29189/commits/1fc96928f3cf1898cdb0e5380a4665fc0e741ff0
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 48b3108d0ed0..84f9ff86d00e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -908,4 +908,9 @@ self: super: {
   # https://github.com/jtdaugherty/text-zipper/issues/11
   text-zipper = dontCheck super.text-zipper;
 
+  # cryptonite == 0.24.x, protolude == 0.2.x
+  wai-secure-cookies = super.wai-secure-cookies.override {
+    cryptonite = super.cryptonite_0_24;
+    protolude = super.protolude_0_2;
+  };
 }
