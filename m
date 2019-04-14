From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hpack-convert: 1.0.1 -> 1.0.2
Date: Sun, 14 Apr 2019 06:01:23 +0000
Message-ID: <59438.patch.33c78e41f94d@nixpkgs.nixlore.dev>
In-Reply-To: <59438@nixpkgs.nixlore.dev>
References: <59438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59438/commits/33c78e41f94df44b93ffaa7e663e677ac7700d5f
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0.1 does not compile with the current package set
---
 .../haskell-modules/configuration-common.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1ab376ab103f..61c69c6b6abf 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1267,4 +1267,16 @@ self: super: {
   # Haddock failure: https://github.com/haskell/haddock/issues/979
   esqueleto = dontHaddock (dontCheck super.esqueleto);
 
+  # Get hpack-convert to compile with the versions of its dependencies in nixpkgs.
+  # The tests are still broken
+  hpack-convert = dontCheck (overrideSrc super.hpack-convert {
+    version = "1.0.2";
+    src = pkgs.fetchFromGitHub {
+      owner = "yamadapc";
+      repo = "hpack-convert";
+      rev = "8695b5666c8ee66785c43074b9ae8b3a5d445192";
+      sha256 = "0aha6jspn7a6vfhkxsp2674valjlmmsssgkp5z7g143xmiq4h8pj";
+    };
+  });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
