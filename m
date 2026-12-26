From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/57] sccache: use tag and hash
Date: Sat, 26 Dec 2026 21:42:36 +0000
Message-ID: <607782.patch.8ffb97664773@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/8ffb97664773a29e0c30a097ec3a1c432db8d189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 60a64a15f45c053fd63d05128af3f96a0dbaea3c)
---
 pkgs/by-name/sc/sccache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index efa286abee44..f3d14d11048c 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -16,8 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "sccache";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WkR7oVSVpr2RAiRULr0EEHZwb4zuZEvNVJthgxThmoI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WkR7oVSVpr2RAiRULr0EEHZwb4zuZEvNVJthgxThmoI=";
   };
 
   cargoHash = "sha256-sFEYobNmhdfTQt+uXHQQx4RnQmmc0nB2bJToqauV1es=";
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Ccache with Cloud Storage";
     mainProgram = "sccache";
     homepage = "https://github.com/mozilla/sccache";
-    changelog = "https://github.com/mozilla/sccache/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/mozilla/sccache/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       doronbehar
     ];
