From: "Pierre Radermecker" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Haskell-language-puppet: don't build haddock
Date: Wed, 20 Dec 2017 14:41:44 +0000
Message-ID: <32896.patch.3e22c56161c7@nixpkgs.nixlore.dev>
In-Reply-To: <32896@nixpkgs.nixlore.dev>
References: <32896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32896/commits/3e22c56161c7830850bb5194a2dc90f154448014
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4253283d3c86..b2d0f6636992 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -996,4 +996,8 @@ self: super: {
   # Duplicate instance with smallcheck.
   store = dontCheck super.store;
 
+  # With ghc-8.2.x haddock would time out for unknown reason
+  # See https://github.com/haskell/haddock/issues/679
+  language-puppet = dontHaddock super.language-puppet;
+
 }
