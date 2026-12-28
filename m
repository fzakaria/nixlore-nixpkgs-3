From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] OVMF: remove redundant strictDeps
Date: Mon, 28 Dec 2026 03:14:57 +0000
Message-ID: <608323.patch.86c00e4ece3a@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/86c00e4ece3a0b4381344e49aee6679e81845e62
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031457.KmiK_Q5YyVUwyXBouPphC0NI4dUfofaZJvRgYmAsmnw@z>

This is not stdenv.mkDerivation ; edk2.mkDerivation enable strictDeps by default.
---
 pkgs/by-name/ov/OVMF/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ov/OVMF/package.nix b/pkgs/by-name/ov/OVMF/package.nix
index 5b3efb797276..1e3ef6710f20 100644
--- a/pkgs/by-name/ov/OVMF/package.nix
+++ b/pkgs/by-name/ov/OVMF/package.nix
@@ -206,7 +206,6 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     dosfstools
     mtools
   ];
-  strictDeps = true;
 
   hardeningDisable = [
     "format"
