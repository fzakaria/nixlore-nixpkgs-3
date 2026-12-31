From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nushell: enable version check
Date: Thu, 31 Dec 2026 11:24:40 +0000
Message-ID: <609787.patch.f5e660624f2d@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/f5e660624f2dd82d2fbcd85b6430c0bf7b9fae48
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112440.NvgYkNBndlS3HLIIlCMdUkFAkTYeIn1D8WJezAKgf8o@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I79d63a3e4cae8fa22358f8d81bcfe6806a6a6964
---
 pkgs/by-name/nu/nushell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index a3b25a783241..e1e021f3b617 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -101,10 +101,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runHook postCheck
     '';
 
-  nativeCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
   checkInputs =
     lib.optionals stdenv.hostPlatform.isDarwin [ curlMinimal ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
