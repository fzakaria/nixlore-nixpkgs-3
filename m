From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.termbox-bindings-c: expose Darwin resize signal
Date: Sun, 20 Dec 2026 07:59:42 +0000
Message-ID: <604973.patch.4658d39f0031@nixpkgs.nixlore.dev>
In-Reply-To: <604973@nixpkgs.nixlore.dev>
References: <604973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604973/commits/4658d39f0031d5c55e88974630674ce94cd49d27
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..6b5e46663d2c 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -24,6 +24,10 @@ self: super:
 
     double-conversion = addExtraLibrary pkgs.libcxx super.double-conversion;
 
+    # SIGWINCH is outside POSIX's strict namespace but is required for resize
+    # notifications. Request Darwin's extensions when compiling the C shim.
+    termbox-bindings-c = appendConfigureFlag "--ghc-option=-optc=-D_DARWIN_C_SOURCE" super.termbox-bindings-c;
+
     # darwin doesn't have sub-second resolution
     # https://github.com/hspec/mockery/issues/11
     mockery = overrideCabal (drv: {
