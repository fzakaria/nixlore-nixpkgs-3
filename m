From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] cert-x-gen: enable version check
Date: Thu, 31 Dec 2026 11:24:44 +0000
Message-ID: <609787.patch.354a71163c89@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/354a71163c897cc7faee0a36146101a67e3d7d92
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112444.3G95qYAvEDqZgwvgavGhifEZ2fDzhVhCzeGZavfb-zQ@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I7f06446c80d7f3073bc58946c46b0e366a6a6964
---
 pkgs/by-name/ce/cert-x-gen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ce/cert-x-gen/package.nix b/pkgs/by-name/ce/cert-x-gen/package.nix
index a5c9e6638526..2dbd3734bc1e 100644
--- a/pkgs/by-name/ce/cert-x-gen/package.nix
+++ b/pkgs/by-name/ce/cert-x-gen/package.nix
@@ -63,6 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     unset RUST_LOG
   '';
 
+  doInstallCheck = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
