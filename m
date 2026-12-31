From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] tdf: enable version check
Date: Thu, 31 Dec 2026 11:24:35 +0000
Message-ID: <609787.patch.1a2ffa8016e8@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/1a2ffa8016e82e9c372bbb57be5704cb679775e6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112435.K0OxZIk_lbgiWBQfbkSVBiSIOLuEDkujfVM0j0n9unk@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I38e3af9aa79fb48039f64d81f2c0affa6a6a6964
---
 pkgs/by-name/td/tdf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 79c19539ee5f..016eec9b7cb6 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   buildFeatures = [
