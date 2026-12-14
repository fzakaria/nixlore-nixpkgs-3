From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raygui: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:20:35 +0000
Message-ID: <602554.patch.99488a1788d1@nixpkgs.nixlore.dev>
In-Reply-To: <602554@nixpkgs.nixlore.dev>
References: <602554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602554/commits/99488a1788d1126b5ff7994e0c26e14b66ad5538
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raygui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/raygui/package.nix b/pkgs/by-name/ra/raygui/package.nix
index 441dcda1d893..dfcc0d98ad82 100644
--- a/pkgs/by-name/ra/raygui/package.nix
+++ b/pkgs/by-name/ra/raygui/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raygui";
   version = "5.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "raysan5";
     repo = "raygui";
