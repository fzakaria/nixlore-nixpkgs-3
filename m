From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gandom-fonts: set __structuredAttrs, strictDeps
Date: Thu, 31 Dec 2026 20:38:20 +0000
Message-ID: <609944.patch.5aeda4708262@nixpkgs.nixlore.dev>
In-Reply-To: <609944@nixpkgs.nixlore.dev>
References: <609944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609944/commits/5aeda4708262e32c8786b999a4547f9c30de662f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gandom-fonts/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ga/gandom-fonts/package.nix b/pkgs/by-name/ga/gandom-fonts/package.nix
index 8b0e90bee32f..6c5fa2562447 100644
--- a/pkgs/by-name/ga/gandom-fonts/package.nix
+++ b/pkgs/by-name/ga/gandom-fonts/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gandom-fonts";
   version = "0.8";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "webfont"
