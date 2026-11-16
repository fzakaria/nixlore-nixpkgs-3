From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kiri: 0.2.1 -> 0.3.2
Date: Mon, 16 Nov 2026 13:22:16 +0000
Message-ID: <589012.patch.08ff94eaf0a5@nixpkgs.nixlore.dev>
In-Reply-To: <589012@nixpkgs.nixlore.dev>
References: <589012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589012/commits/08ff94eaf0a54c53e1fc017527110a5be437dda5
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiri/darwin.nix  | 2 +-
 pkgs/by-name/ki/kiri/linux.nix   | 4 ++--
 pkgs/by-name/ki/kiri/package.nix | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiri/darwin.nix b/pkgs/by-name/ki/kiri/darwin.nix
index 32715c78e0ce..2ce512fb2c91 100644
--- a/pkgs/by-name/ki/kiri/darwin.nix
+++ b/pkgs/by-name/ki/kiri/darwin.nix
@@ -11,7 +11,7 @@ let
   sources = {
     aarch64-darwin = fetchurl {
       url = "https://github.com/libracoder/kiri/releases/download/v${version}/Kiri-${version}-arm64.tar.gz";
-      hash = "sha256-e+HCiwjy50rC70+JcqPalR+JpONfEKRh3Oyw+tm5SvI=";
+      hash = "sha256-IEgjkHMDl8SoSFhGBt4uro7Klf2JS7Xt/pE7D5XTm1c=";
     };
   };
 in
diff --git a/pkgs/by-name/ki/kiri/linux.nix b/pkgs/by-name/ki/kiri/linux.nix
index 36890fef0f6e..e86d723624de 100644
--- a/pkgs/by-name/ki/kiri/linux.nix
+++ b/pkgs/by-name/ki/kiri/linux.nix
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "libracoder";
     repo = "kiri";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XmY66vyM/jnI0tDhKEjx8yKFXLjf/q0WojtU4/fgwxk=";
+    hash = "sha256-nuWw7Lh/T9s+YyHC6uxLt/XlVhfscRrNF3E3lkFHWwg=";
   };
 
-  cargoHash = "sha256-zYHkfntI7KAHUA3/11StA09IWJnsiA9axkwec51utss=";
+  cargoHash = "sha256-uHPhXxtiXKwUa3I53WFzuiG+Fc52SHdQpAZ/AjPNdkQ=";
 
   # Upstream stamps the version into Cargo.toml at release time; checkouts say 0.0.0.
   postPatch = ''
diff --git a/pkgs/by-name/ki/kiri/package.nix b/pkgs/by-name/ki/kiri/package.nix
index c379ff10af98..e05e2bfadf8d 100644
--- a/pkgs/by-name/ki/kiri/package.nix
+++ b/pkgs/by-name/ki/kiri/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.2.1";
+  version = "0.3.2";
 
   passthru.updateScript = ./update.sh;
 
