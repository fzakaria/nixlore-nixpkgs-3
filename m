From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlykey-cli: disable pythonMetadataCheckPhase to fix build
Date: Fri, 25 Dec 2026 22:29:56 +0000
Message-ID: <607423.patch.d15fa1e297de@nixpkgs.nixlore.dev>
In-Reply-To: <607423@nixpkgs.nixlore.dev>
References: <607423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607423/commits/d15fa1e297de2e5468ab0b9d78c805f95333cc6f
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is called "onlykey" on PyPI, whereas the derivation's pname
is set to "onlykey-cli", which seems to be what upstream prefers to call
the program, too. Either way, pname "onlykey" is already taken by the
corresponding graphical application.
---
 pkgs/by-name/on/onlykey-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onlykey-cli/package.nix b/pkgs/by-name/on/onlykey-cli/package.nix
index cd2016c45fb7..50624ba7925f 100644
--- a/pkgs/by-name/on/onlykey-cli/package.nix
+++ b/pkgs/by-name/on/onlykey-cli/package.nix
@@ -51,6 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # Requires having the physical onlykey (a usb security key)
   doCheck = false;
+  dontCheckPythonMetadata = true;
   pythonImportsCheck = [
     "onlykey.client"
     "onlykey.age_plugin.cli"
