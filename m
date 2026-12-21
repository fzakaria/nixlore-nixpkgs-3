From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph: 5.9.1 -> 5.9.5
Date: Mon, 21 Dec 2026 09:19:31 +0000
Message-ID: <605396.patch.91ecc0f7e550@nixpkgs.nixlore.dev>
In-Reply-To: <605396@nixpkgs.nixlore.dev>
References: <605396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605396/commits/91ecc0f7e550a54fd2b8508de69a7d2ab0c79613
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index e809fb995dce..cef7f3f3df4f 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -15,19 +15,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geph5";
-  version = "5.9.1";
+  version = "5.9.5";
 
   src = fetchFromGitHub {
     owner = "geph-official";
     repo = "gephgui-pkg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GP9kLtC3OrwHIfNena/wLDeWLkLGIOtvE5UpNUiSoco=";
+    hash = "sha256-1Xt90lsWUNF66SNwCqe6s4N+5PK3WWA1sNq5OCW94Gc=";
     fetchSubmodules = true;
   };
 
   sourceRoot = "${finalAttrs.src.name}/geph5";
 
-  cargoHash = "sha256-5krILNIoc9xtDfSP37xVB+GEegvBGOOPETvMxA9GAVI=";
+  cargoHash = "sha256-ja0TzjSzzalWARuDpV8RnlKXhWcPdBWMJf6AtLLvyBY=";
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace binaries/geph5-app/src/platform.rs \
