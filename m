From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] haskell-amqp-conduit: broken on GHC 7.8.x because of dependency on mtl 2.2.x
Date: Sun, 08 Feb 2015 19:21:42 +0000
Message-ID: <6237.patch.02ff4444d729@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/02ff4444d7296796f959eab1d4b26bb20689180a
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
index 74dcb24ec77d..055c2c10999b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
@@ -71,8 +71,8 @@ self: super: {
   seqid = super.seqid_0_1_0;
   seqid-streams = super.seqid-streams_0_1_0;
 
-  # https://github.com/ivan-m/monad-levels/issues/1
-  monad-levels = dontDistribute super.monad-levels;
+  # Requires mtl 2.2.x: https://github.com/tatac1/amqp-conduit/issues/1
+  amqp-conduit = markBroken super.amqp-conduit;
 
 }
 
