From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tftui: 0.13.5 -> 0.14.1
Date: Sat, 02 Jan 2027 16:15:07 +0000
Message-ID: <610671.patch.64b80d4aebaa@nixpkgs.nixlore.dev>
In-Reply-To: <610671@nixpkgs.nixlore.dev>
References: <610671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610671/commits/64b80d4aebaa453c8d8b1c0e5120de9cf9347610
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [update](https://github.com/idoavrah/terraform-tui/releases/tag/v0.14.1)
includes a full rewrite of the internals, including a change of the build system.
---
 doc/release-notes/rl-2705.section.md | 4 ++++
 pkgs/by-name/tf/tftui/package.nix    | 6 +++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 675b4c5d2cff..186b4eadd4df 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -176,6 +176,10 @@
 
 - GHC no longer uses the deprecated gold linker on certain GNU platforms. It now always uses the platform's default linker.
 
+- `tftui` has been updated to [0.14.1](https://github.com/idoavrah/terraform-tui/releases/tag/v0.14.1), which includes
+  a full rewrite of its internals.
+  While the changelog promises unchanged keys and flags it is possible to encounter some observable differences.
+
 - `ente-desktop` has been updated to [2.0.0](https://ente.com/blog/photos-desktop-v2/).
   Navigation has moved to the left sidebar, and Albums and People now have separate pages.
 
diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
index eb883fc25b27..c42feaf21b1b 100644
--- a/pkgs/by-name/tf/tftui/package.nix
+++ b/pkgs/by-name/tf/tftui/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tftui";
-  version = "0.13.5";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "idoavrah";
     repo = "terraform-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xOlPuPVwfVT7jfBJPqZ5FbOs80HE0k2ZqcA+Jcxh9p4=";
+    hash = "sha256-Up+PYu7NTOc7F+Ynu7fQL0c9p5mTRbIeYWS/YU66esQ=";
   };
 
   pythonRelaxDeps = [
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapper
   ];
 
-  build-system = [ python3Packages.poetry-core ];
+  build-system = [ python3Packages.hatchling ];
 
   dependencies = with python3Packages; [
     posthog
