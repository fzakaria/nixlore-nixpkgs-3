From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garamond-libre: set __structuredAttrs, strictDeps
Date: Sat, 26 Dec 2026 23:26:28 +0000
Message-ID: <607810.patch.2a1973b9b375@nixpkgs.nixlore.dev>
In-Reply-To: <607810@nixpkgs.nixlore.dev>
References: <607810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607810/commits/2a1973b9b3757287928e8c6fd778c89bc8708bc8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garamond-libre/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ga/garamond-libre/package.nix b/pkgs/by-name/ga/garamond-libre/package.nix
index fc5cf7584732..48df4575c4f1 100644
--- a/pkgs/by-name/ga/garamond-libre/package.nix
+++ b/pkgs/by-name/ga/garamond-libre/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "garamond-libre";
   version = "1.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://github.com/dbenjaminmiller/garamond-libre/releases/download/${finalAttrs.version}/garamond-libre_${finalAttrs.version}.zip";
     stripRoot = false;
