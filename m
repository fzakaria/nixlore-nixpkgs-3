From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell: ghcjs packages: fix build of fail
Date: Mon, 23 Oct 2017 15:06:19 +0000
Message-ID: <30726.patch.770e70817e6a@nixpkgs.nixlore.dev>
In-Reply-To: <30726@nixpkgs.nixlore.dev>
References: <30726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30726/commits/770e70817e6a6fa27fb1dc51b8510437ab7e11fe
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index 0f17f5ce707b..bd35c1cb3ae2 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -68,6 +68,9 @@ self: super:
 
 ## OTHER PACKAGES
 
+  # haddock throws the error: No input file(s).
+  fail = dontHaddock super.fail;
+
   cereal = addBuildDepend super.cereal [ self.fail ];
 
   entropy = overrideCabal super.entropy (old: {
