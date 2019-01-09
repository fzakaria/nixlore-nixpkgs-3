From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.tdigest: jailbreak
Date: Wed, 09 Jan 2019 02:33:08 +0000
Message-ID: <53680.patch.ed241ded325e@nixpkgs.nixlore.dev>
In-Reply-To: <53680@nixpkgs.nixlore.dev>
References: <53680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53680/commits/ed241ded325e4ab469d35dafad1663976be9daab
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't publish releases or revisions to relax test bounds.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d879f4cf1961..f4bda72cb70e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1198,7 +1198,7 @@ self: super: {
   hlint = super.hlint.overrideScope (self: super: { haskell-src-exts = self.haskell-src-exts_1_21_0; });
   hoogle = super.hoogle.overrideScope (self: super: { haskell-src-exts = self.haskell-src-exts_1_21_0; });
 
-  # jailbreak tasty < 1.2: https://github.com/phadej/tdigest/issues/30
+  # Jailbreak tasty < 1.2: https://github.com/phadej/tdigest/issues/30
   tdigest = doJailbreak super.tdigest; # until tdigest > 0.2.1
 
   # These patches contain fixes for 8.6 that should be safe for
