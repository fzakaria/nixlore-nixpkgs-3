From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sc-controller_1: ignore pre-releases in updateScript
Date: Fri, 25 Dec 2026 03:37:24 +0000
Message-ID: <607118.patch.4149370da096@nixpkgs.nixlore.dev>
In-Reply-To: <607118@nixpkgs.nixlore.dev>
References: <607118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607118/commits/4149370da09690fc256a0c1580320e8ffbc343ee
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sc/sc-controller_1/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/sc-controller_1/package.nix b/pkgs/by-name/sc/sc-controller_1/package.nix
index 10c1231973e0..b24e68433c30 100644
--- a/pkgs/by-name/sc/sc-controller_1/package.nix
+++ b/pkgs/by-name/sc/sc-controller_1/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
   wrapGAppsHook4,
   gettext,
   gtk4,
@@ -109,6 +110,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Python project is called sccontroller
   dontCheckPythonMetadata = true;
 
+  # Ignore upstream's automatic pre-releases
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^v(1\\.[0-9.]+)$" ]; };
+
   meta = {
     homepage = "https://github.com/C0rn3j/sc-controller";
     # donations: https://www.patreon.com/kozec
