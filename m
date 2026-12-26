From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nss: fix shebang of nss-config
Date: Sat, 26 Dec 2026 22:13:36 +0000
Message-ID: <607792.patch.2adb8bf40bd4@nixpkgs.nixlore.dev>
In-Reply-To: <607792@nixpkgs.nixlore.dev>
References: <607792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607792/commits/2adb8bf40bd4744106514a9d88f566dd414d8ab9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index 393c1c826dc8..cf338d94dd4e 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -219,6 +219,11 @@ stdenv.mkDerivation (
       ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libnssckbi${stdenv.hostPlatform.extensions.sharedLibrary}
     '';
 
+    preFixup = ''
+      # xml2-config will end up in $dev, so we must patch its shebangs for the build host
+      patchShebangs --build $out/bin/nss-config
+    '';
+
     postFixup =
       let
         isCross = stdenv.hostPlatform != stdenv.buildPlatform;
