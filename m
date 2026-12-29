From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fraunces: set __structuredAttrs, strictDeps
Date: Tue, 29 Dec 2026 22:53:55 +0000
Message-ID: <609187.patch.2c818d656f25@nixpkgs.nixlore.dev>
In-Reply-To: <609187@nixpkgs.nixlore.dev>
References: <609187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609187/commits/2c818d656f2537ecaee09f961bed2505dbff5f04
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fraunces/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/fraunces/package.nix b/pkgs/by-name/fr/fraunces/package.nix
index 9a13e91db8d1..61bb48b22dd4 100644
--- a/pkgs/by-name/fr/fraunces/package.nix
+++ b/pkgs/by-name/fr/fraunces/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fraunces";
   version = "1.000";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://github.com/undercasetype/Fraunces/releases/download/${finalAttrs.version}/UnderCaseType_Fraunces_${finalAttrs.version}.zip";
     hash = "sha256-hu2G4Fs2I3TMEy/EBFnc88Pv3c8Mpc5rm3OwVvol7gQ=";
