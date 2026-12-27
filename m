From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arkpandora_ttf: set __structuredAttrs, strictDeps
Date: Sun, 27 Dec 2026 11:06:26 +0000
Message-ID: <607998.patch.0b2a44cd3d72@nixpkgs.nixlore.dev>
In-Reply-To: <607998@nixpkgs.nixlore.dev>
References: <607998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607998/commits/0b2a44cd3d72a608cbbd40cf773d6a4db6dbcb75
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkpandora_ttf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ar/arkpandora_ttf/package.nix b/pkgs/by-name/ar/arkpandora_ttf/package.nix
index 937898c12072..f601820ada05 100644
--- a/pkgs/by-name/ar/arkpandora_ttf/package.nix
+++ b/pkgs/by-name/ar/arkpandora_ttf/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arkpandora";
   version = "2.04";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     urls = [
       "http://distcache.FreeBSD.org/ports-distfiles/ttf-arkpandora-${finalAttrs.version}.tgz"
