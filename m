From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] haskell.packages.ghc914.botan-{bindings,low}: jailbreak
Date: Sat, 21 Nov 2026 12:32:50 +0000
Message-ID: <591265.patch.8ff8c84c41a5@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/8ff8c84c41a5dea2809a991b0fd800faa47a25e8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123250.pR7d1jIlq-7cjKL3YE6-3B6vs7kLs5w2kXR-cv3eJDc@z>

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 32f91cb41d6a..3ef9e6da0117 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -309,6 +309,10 @@ with haskellLib;
   # Upstream unmaintained according to https://github.com/typeclasses/chell/issues/5#issuecomment-3152262118
   chell = doJailbreak super.chell;
 
+  # 2026-12-20: allow base 4.22
+  botan-bindings = warnAfterVersion "0.3.0.0" (doJailbreak super.botan-bindings);
+  botan-low = warnAfterVersion "0.2.0.1" (doJailbreak super.botan-low);
+
   #
   # Test suite issues
   #
