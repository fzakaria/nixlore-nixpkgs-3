From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] haskell-pantry: disable test suite to fix the build
Date: Sun, 11 Aug 2019 08:25:27 +0000
Message-ID: <66468.patch.57343fb7030c@nixpkgs.nixlore.dev>
In-Reply-To: <66468@nixpkgs.nixlore.dev>
References: <66468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66468/commits/57343fb7030c2b9b47881446ee47f18c0ec07e3e
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b7d95e567c85..b5f1db71e317 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -589,5 +589,6 @@ self: super: builtins.intersectAttrs super {
   # Tests require internet
   dhall_1_25_0 = dontCheck super.dhall_1_25_0;
   http-download = dontCheck super.http-download;
+  pantry = dontCheck super.pantry;
 
 }
