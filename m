From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nacelle: set __structuredAttrs, strictDeps
Date: Sun, 20 Dec 2026 00:51:34 +0000
Message-ID: <604871.patch.1510834f7af9@nixpkgs.nixlore.dev>
In-Reply-To: <604871@nixpkgs.nixlore.dev>
References: <604871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604871/commits/1510834f7af9bdbaa4ec607caa8611c0eee90f80
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nacelle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nacelle/package.nix b/pkgs/by-name/na/nacelle/package.nix
index beda83c7ea7e..86d801edc5b0 100644
--- a/pkgs/by-name/na/nacelle/package.nix
+++ b/pkgs/by-name/na/nacelle/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nacelle";
   version = "1.00";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://dotcolon.net/files/fonts/nacelle_${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
