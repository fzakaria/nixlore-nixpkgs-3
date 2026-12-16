From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsignal-ffi: 0.106.1 -> 0.109.3
Date: Wed, 16 Dec 2026 18:14:03 +0000
Message-ID: <603319.patch.f18c55b753d9@nixpkgs.nixlore.dev>
In-Reply-To: <603319@nixpkgs.nixlore.dev>
References: <603319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603319/commits/f18c55b753d9f70ecc8a0253539d0409323b333b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsignal-ffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
index bafd05165f4e..2fe5cdc15eb6 100644
--- a/pkgs/by-name/li/libsignal-ffi/package.nix
+++ b/pkgs/by-name/li/libsignal-ffi/package.nix
@@ -13,14 +13,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-ffi";
   # must match the version used in mautrix-signal
   # see https://github.com/mautrix/signal/issues/401
-  version = "0.106.1";
+  version = "0.109.3";
 
   src = fetchFromGitHub {
     fetchSubmodules = true;
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNpdzlRf8T+wheiZLM3kfxeC7YGlg5mxOlON3S9E4CY=";
+    hash = "sha256-m7gul7wLD0pD+zniaFJPDhAj3LAe7UIejWrGGlJD4HQ=";
   };
 
   postPatch =
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
   };
 
-  cargoHash = "sha256-bKUfnHyhmX9ee/Bgwos+GOSy0ra7KsdKsIyUUAz7PAw=";
+  cargoHash = "sha256-3zwL5rewR8bUwlEcqOPiOCgSW13AmLWrfr8rrvMyM6E=";
 
   cargoBuildFlags = [
     "-p"
