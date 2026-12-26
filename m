From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: enable structuredAttrs
Date: Sat, 26 Dec 2026 22:49:40 +0000
Message-ID: <607807.patch.53386f8c3c10@nixpkgs.nixlore.dev>
In-Reply-To: <607807@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807/commits/53386f8c3c104fc54e5980e3c50de4cbf1cce896
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xen/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 4bdd3ad65da4..592106665a86 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -289,6 +289,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ux5mDeCIelxrbkoo3bsUXuXjbpAvqTkC8djzrl8B828=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
