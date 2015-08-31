From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-lucid: disable tests
Date: Mon, 31 Aug 2015 01:48:40 +0000
Message-ID: <9568.patch.cf3e2a5f5bc6@nixpkgs.nixlore.dev>
In-Reply-To: <9568@nixpkgs.nixlore.dev>
References: <9568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9568/commits/cf3e2a5f5bc60d4c1260f50f73be3990bef2c2d5
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They buggily make assumptions about the order in which strings appear
in a hash table and thereby fail on i686-linux. See
http://hydra.nixos.org/build/25132604/log/raw and
https://github.com/chrisdone/lucid/issues/25
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e107e0b14586..fa3b738ddc4b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -430,6 +430,7 @@ self: super: {
   language-slice = dontCheck super.language-slice;
   lensref = dontCheck super.lensref;
   liquidhaskell = dontCheck super.liquidhaskell;
+  lucid = dontCheck super.lucid; #https://github.com/chrisdone/lucid/issues/25
   lvmrun = dontCheck super.lvmrun;
   memcache = dontCheck super.memcache;
   milena = dontCheck super.milena;
