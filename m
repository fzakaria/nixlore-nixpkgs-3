From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] sequoia-chameleon-gnupg: enable __structuredAttrs
Date: Sat, 05 Dec 2026 22:12:54 +0000
Message-ID: <598119.patch.f81633d8c26c@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/f81633d8c26cf7ec333c68040642530129de96f7
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index b46f05cb55fe..8d6d4c88a322 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-yoZExW2gulDFB6oc5rFizeYXXcVwrQbGlAgE2FdJlUA=";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     pkg-config
