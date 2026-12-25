From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sc-controller_0: don't check Python metadata
Date: Fri, 25 Dec 2026 03:37:22 +0000
Message-ID: <607118.patch.f361550c15b2@nixpkgs.nixlore.dev>
In-Reply-To: <607118@nixpkgs.nixlore.dev>
References: <607118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607118/commits/f361550c15b2209c38ff1c25ed001baef9bdc2d9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/sc/sc-controller_0/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/sc-controller_0/package.nix b/pkgs/by-name/sc/sc-controller_0/package.nix
index 2bcdb4572edd..a6ea4d28a2da 100644
--- a/pkgs/by-name/sc/sc-controller_0/package.nix
+++ b/pkgs/by-name/sc/sc-controller_0/package.nix
@@ -101,6 +101,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doInstallCheck = true;
 
+  # Python project is called sccontroller
+  dontCheckPythonMetadata = true;
+
   meta = {
     homepage = "https://github.com/C0rn3j/sc-controller";
     # donations: https://www.patreon.com/kozec
