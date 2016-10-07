From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esqueleto: fix compilation with ghc-8.0.1
Date: Fri, 07 Oct 2016 10:10:21 +0000
Message-ID: <19322.patch.41bba03f686c@nixpkgs.nixlore.dev>
In-Reply-To: <19322@nixpkgs.nixlore.dev>
References: <19322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19322/commits/41bba03f686c63bf57f2bb8c3e1e6956c00a6690
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c05345494f1a..a5a37f7b44ef 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -766,6 +766,17 @@ self: super: {
     '';
   });
 
+  # no official release of esqueleto builds
+  # use fork of master that has build fixes
+  esqueleto = overrideCabal super.esqueleto (drv: {
+    src = pkgs.fetchFromGitHub {
+      owner = "tebello-thejane";
+      repo = "esqueleto";
+      sha256 = "0fngapza6cd1gwq2cl4520yv1rqibdd39ljamqmnkq4wikg8s7cb";
+      rev = "ea00e73e0496464500d4e35d1c9108b55fe186a5";
+    };
+  });
+
   # Fine-tune the build.
   structured-haskell-mode = (overrideCabal super.structured-haskell-mode (drv: {
     # Bump version to latest git-version to get support for Emacs 25.x.
