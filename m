From: "Theodore Witkamp" <theodore.witkamp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackage.wai-cors: Disable cabal check
Date: Thu, 06 Oct 2016 00:18:02 +0000
Message-ID: <19277.patch.d4566400c984@nixpkgs.nixlore.dev>
In-Reply-To: <19277@nixpkgs.nixlore.dev>
References: <19277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19277/commits/d4566400c984d3a5fe41e0a20acf3898d2063f6f
X-GitHub-Login: witkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

External program is used in tests.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 657b25afbe52..b997c5634c2c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -275,6 +275,7 @@ self: super: {
   xmlgen = dontCheck super.xmlgen;
   hapistrano = dontCheck super.hapistrano;
   HerbiePlugin = dontCheck super.HerbiePlugin;
+  wai-cors = dontCheck super.wai-cors;
 
   # These packages try to access the network.
   amqp = dontCheck super.amqp;
