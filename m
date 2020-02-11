From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/52] haskell-construct: drop obsolete overrides
Date: Tue, 11 Feb 2020 11:36:41 +0000
Message-ID: <79819.patch.78a2350f2c60@nixpkgs.nixlore.dev>
In-Reply-To: <79819@nixpkgs.nixlore.dev>
References: <79819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79819/commits/78a2350f2c60a7c392dabfe30aef384129368adc
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2b5793c11a1f..df149847dc25 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1378,12 +1378,6 @@ self: super: {
   # Unnecessary upper bound on vector <0.12.1
   bitwise-enum = doJailbreak super.bitwise-enum;
 
-  # Needs more recent versions of those libraries
-  construct = super.construct.overrideScope (self: super: {
-    incremental-parser = self.incremental-parser_0_4;
-    monoid-subclasses = self.monoid-subclasses_1_0_1;
-  });
-
   # Needs more recent streamly version
   streamly-bytestring = super.streamly-bytestring.override {
     streamly = self.streamly_0_7_1;
