From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mon16: set __structuredAttrs, strictDeps
Date: Tue, 29 Dec 2026 22:58:29 +0000
Message-ID: <609190.patch.5f0d8885ce97@nixpkgs.nixlore.dev>
In-Reply-To: <609190@nixpkgs.nixlore.dev>
References: <609190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609190/commits/5f0d8885ce97861d061291603a9b044cde51e278
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mno16/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mn/mno16/package.nix b/pkgs/by-name/mn/mno16/package.nix
index 7f68ef817924..5715afa49482 100644
--- a/pkgs/by-name/mn/mno16/package.nix
+++ b/pkgs/by-name/mn/mno16/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mno16";
   version = "1.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://github.com/sevmeyer/mno16/releases/download/${finalAttrs.version}/mno16-${finalAttrs.version}.zip";
     stripRoot = false;
