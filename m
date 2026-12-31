From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] xdcc-cli: enable version check
Date: Thu, 31 Dec 2026 11:24:29 +0000
Message-ID: <609787.patch.31a4bf8aff36@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/31a4bf8aff362564c26c637b18e96932aa2ef599
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112429.EmhKHNXJKay48hZzUkvLtgI7QSUkrS37GTfsMt0NzEA@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: If71affb306696797d74264adb68049306a6a6964
---
 pkgs/by-name/xd/xdcc-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
index 4997f9f44467..14e7ebd0ad6d 100644
--- a/pkgs/by-name/xd/xdcc-cli/package.nix
+++ b/pkgs/by-name/xd/xdcc-cli/package.nix
@@ -19,6 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-qAQkKGyLEUR4Pf5KVjqBsdyFxsgD/docRWKrQsf7KVo=";
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
