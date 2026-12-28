From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xdg-utils: enable strictDeps
Date: Mon, 28 Dec 2026 23:21:55 +0000
Message-ID: <608719.patch.fdac7dfc0113@nixpkgs.nixlore.dev>
In-Reply-To: <608719@nixpkgs.nixlore.dev>
References: <608719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608719/commits/fdac7dfc011331621e676cb05c2e54b3e56af077
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 57ed27be5d76..c8037466a8c6 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -95,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
   # explicitly provide a runtime shell so patchShebangs is consistent across build platforms
   buildInputs = [ bash ];
 
+  strictDeps = true;
+
   preFixup = lib.concatStringsSep "\n" (
     map (resholve.phraseSolution "xdg-utils-resholved") finalAttrs.passthru.solutions
   );
