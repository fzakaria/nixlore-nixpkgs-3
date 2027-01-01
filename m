From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] augustus: modernize
Date: Fri, 01 Jan 2027 00:54:02 +0000
Message-ID: <610006.patch.7f2b3e0f52d5@nixpkgs.nixlore.dev>
In-Reply-To: <610006@nixpkgs.nixlore.dev>
References: <610006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610006/commits/7f2b3e0f52d533067fe43a47d9a01cf08ef44700
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index 584fe65fef59..91afe517f664 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -5,8 +5,9 @@
   cmake,
   darwin,
   dav1d,
-  libicns,
   imagemagick,
+  libicns,
+  nix-update-script,
   sdl3,
   sdl3-mixer,
 }:
@@ -15,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "augustus";
   version = "5.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Keriew";
     repo = "augustus";
@@ -53,15 +57,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source re-implementation of Caesar III. Fork of Julius incorporating gameplay changes";
-    mainProgram = "augustus";
     homepage = "https://github.com/Keriew/augustus";
+    changelog = "https://github.com/Keriew/augustus/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       Thra11
       matteopacini
     ];
+    platforms = lib.platforms.unix;
+    mainProgram = "augustus";
   };
 })
