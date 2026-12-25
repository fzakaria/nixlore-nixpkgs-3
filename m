From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sc-controller_1: don't check Python metadata
Date: Fri, 25 Dec 2026 03:37:23 +0000
Message-ID: <607118.patch.12d3bf670a16@nixpkgs.nixlore.dev>
In-Reply-To: <607118@nixpkgs.nixlore.dev>
References: <607118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607118/commits/12d3bf670a167ab73b00720954f8fd2d0d2b278e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sc/sc-controller_1/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/sc-controller_1/package.nix b/pkgs/by-name/sc/sc-controller_1/package.nix
index e7adb315aa9f..10c1231973e0 100644
--- a/pkgs/by-name/sc/sc-controller_1/package.nix
+++ b/pkgs/by-name/sc/sc-controller_1/package.nix
@@ -106,6 +106,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doInstallCheck = true;
 
+  # Python project is called sccontroller
+  dontCheckPythonMetadata = true;
+
   meta = {
     homepage = "https://github.com/C0rn3j/sc-controller";
     # donations: https://www.patreon.com/kozec
