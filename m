From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cosmic-sound-theme: remove CC as well as separateDebugInfo
Date: Mon, 14 Dec 2026 17:54:38 +0000
Message-ID: <602412.patch.acd59fdc7975@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/acd59fdc7975c986c67ce7d67d03c3b956ba30e6
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing is compiled here, so there is no `DebugInfo` to separate.
---
 pkgs/by-name/co/cosmic-sound-theme/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-sound-theme/package.nix b/pkgs/by-name/co/cosmic-sound-theme/package.nix
index fe65d05eca07..02e514e9b067 100644
--- a/pkgs/by-name/co/cosmic-sound-theme/package.nix
+++ b/pkgs/by-name/co/cosmic-sound-theme/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivationNoCC (finalAttrs: {
   pname = "cosmic-sound-theme";
   version = "1.12.0";
 
@@ -22,7 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
-  separateDebugInfo = true;
 
   nativeBuildInputs = [
     meson
