From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucode: fix build on aarch64-linux
Date: Tue, 15 Dec 2026 16:21:56 +0000
Message-ID: <602838.patch.752c6aa29094@nixpkgs.nixlore.dev>
In-Reply-To: <602838@nixpkgs.nixlore.dev>
References: <602838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602838/commits/752c6aa290945884dff99e674baa742eac78d9a8
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucode/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/uc/ucode/package.nix b/pkgs/by-name/uc/ucode/package.nix
index 11dcec8d9476..976b44496917 100644
--- a/pkgs/by-name/uc/ucode/package.nix
+++ b/pkgs/by-name/uc/ucode/package.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ucode-lang/ucode/commit/beafcff845fcdbb46308ee54422661e80300079d.patch";
       hash = "sha256-JcBk8kJHDlHLRuVR2fmsSfWqVmbFZMPF16+nPp6QFf4=";
     })
+    # fix missing __u128 on aarch64-linux
+    (fetchpatch {
+      url = "https://github.com/ucode-lang/ucode/commit/e9972df30d142b2d8330f1ccb47e96e9e43bddcc.patch";
+      hash = "sha256-pbwosPLNNVSn+aqiCZhZEhEdMxF+bip5rIoZ7sVnB2k=";
+    })
   ];
 
   buildInputs = [
