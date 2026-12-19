From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.ghc-debug-brick: apply patches for brick 3.1
Date: Sat, 19 Dec 2026 18:12:37 +0000
Message-ID: <604748.patch.90cfe93e6cf0@nixpkgs.nixlore.dev>
In-Reply-To: <604748@nixpkgs.nixlore.dev>
References: <604748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604748/commits/90cfe93e6cf0faef35e5f3b20f4576ee69d2b03b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix   | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8472613dc614..8c782a89271e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1805,6 +1805,24 @@ with haskellLib;
       relative = "ghc-debug-brick";
       sha256 = "sha256-vBbzOhzKeqYss6+1NeGss4b3AWEbhpe+G3/Cno9pWtM";
     })
+    (fetchpatch {
+      name = "add-source-repository-stanzas.patch";
+      url = "https://gitlab.haskell.org/ghc/ghc-debug/-/commit/1bc4d507704ff033eba803ce23ec931d180e78b4.patch";
+      relative = "ghc-debug-brick";
+      sha256 = "sha256-TdA2bZFPHWTL0m10LZ85QhDbshJCUh2E8DVoWCEynt8=";
+    })
+    (fetchpatch {
+      name = "format-cabal.patch";
+      url = "https://gitlab.haskell.org/ghc/ghc-debug/-/commit/f69a20d955f75b0acdcec9632f7a6b73f89a7ee1.patch";
+      relative = "ghc-debug-brick";
+      sha256 = "sha256-/z8hc8+LJuPDgIOOC1ft4HHSKNzx9+p4Fmbd2kJm2g0=";
+    })
+    (fetchpatch {
+      name = "support-brick-3.1.patch";
+      url = "https://gitlab.haskell.org/ghc/ghc-debug/-/commit/94aa7fe1cd6b81666324f5af059dda5dff4e4562.patch";
+      relative = "ghc-debug-brick";
+      sha256 = "sha256-nfxRMCETA2AKvcxYrm1y1vAuwExhhLR0w6VLNxXPIgc=";
+    })
   ] super.ghc-debug-brick;
 
   # 2024-03-02: vty <5.39 - https://github.com/reflex-frp/reflex-ghci/pull/33
