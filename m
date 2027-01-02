From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] edgepad: 0.4.2 -> 0.5.0
Date: Sat, 02 Jan 2027 05:25:36 +0000
Message-ID: <610441.patch.efa751557562@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/efa751557562397983fa918582bf996ebd0f1f82
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edgepad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edgepad/package.nix b/pkgs/by-name/ed/edgepad/package.nix
index b4386b57555a..8924d19c66b8 100644
--- a/pkgs/by-name/ed/edgepad/package.nix
+++ b/pkgs/by-name/ed/edgepad/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "edgepad";
-  version = "0.4.2";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "assembledev";
     repo = "edgepad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yuwYSA036/H4U3W7uEeVBnep2JzmvJcp+B2d+cHBh4U=";
+    hash = "sha256-dboNBS7mrgXzc5Dvhfg3k0oPWzSnbQinQZBfrP1A31o=";
   };
 
-  cargoHash = "sha256-K365BIWI9I88vAF3+jQNfSVa2iK0+mAx4twimOCmk3E=";
+  cargoHash = "sha256-yMYpX9WEB3QgXhSre6W1Oi7IsIQPKtUp/z1D1Emep/s=";
 
   postInstall = ''
     install -Dm644 packaging/70-edgepad.rules "$out/lib/udev/rules.d/70-edgepad.rules"
