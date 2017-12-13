From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] haskellPackages.uuagc-bootstrap: don't haddock
Date: Wed, 13 Dec 2017 10:19:58 +0000
Message-ID: <32629.patch.9c9ff37eb390@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/9c9ff37eb390d81fe86a4911ab22c34d127b4581
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is just uuagc itself but preprocessed by uuagc.
Not haddocking should save some space and build time.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 008e815ba335..4ad38162a82a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -456,6 +456,9 @@ self: super: {
   # no haddock since this is an umbrella package.
   cloud-haskell = dontHaddock super.cloud-haskell;
 
+  # Don't haddock because it is only used for bootstrapping.
+  uuagc-bootstrap = dontHaddock super.uuagc-bootstrap;
+
   # This packages compiles 4+ hours on a fast machine. That's just unreasonable.
   CHXHtml = dontDistribute super.CHXHtml;
 
