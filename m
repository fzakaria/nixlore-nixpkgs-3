From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] md-lsp: enable version check
Date: Thu, 31 Dec 2026 11:24:35 +0000
Message-ID: <609787.patch.a341bc6c6283@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/a341bc6c6283ee7962d8a156fcd0cae7b3b7f9f0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112435.Q2Vj2DsGGcVkTbqR9RNma5RKoK6befv-rZUpdDV4aVQ@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I463d41ef7948ab3f313550fe0f10c8596a6a6964
---
 pkgs/by-name/md/md-lsp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/md/md-lsp/package.nix b/pkgs/by-name/md/md-lsp/package.nix
index 37fc33ab9c9b..e1d96fa6b963 100644
--- a/pkgs/by-name/md/md-lsp/package.nix
+++ b/pkgs/by-name/md/md-lsp/package.nix
@@ -19,6 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-YS7ANZlxlRpl4ww/EJM57MTb+5WAW4mH6cQoziFCv18=";
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
