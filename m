From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libghostty-vt: 1.0.2 -> 1.1.0
Date: Wed, 23 Dec 2026 10:40:04 +0000
Message-ID: <606347.patch.35b6abb0e50e@nixpkgs.nixlore.dev>
In-Reply-To: <606347@nixpkgs.nixlore.dev>
References: <606347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606347/commits/35b6abb0e50eab1461ebe673a4a2c72183217349
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223104004.sDrhY3WizXYfiKjrv1N6qtUxvi8Iqk20nXVfPkRHFEA@z>

---
 pkgs/by-name/li/libghostty-vt/deps.nix    | 6 +++---
 pkgs/by-name/li/libghostty-vt/package.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libghostty-vt/deps.nix b/pkgs/by-name/li/libghostty-vt/deps.nix
index 32ac4b23f259..981e5129940a 100644
--- a/pkgs/by-name/li/libghostty-vt/deps.nix
+++ b/pkgs/by-name/li/libghostty-vt/deps.nix
@@ -99,10 +99,10 @@ let
       url = "https://deps.files.ghostty.org/N-V-__8AAEbOfQBnvcFcCX2W5z7tDaN8vaNZGamEQtNOe0UI.tar.gz";
       hash = "sha256-/jVT7+874LCeSF/pdNVTFoSOfRisSqxCJnt5/SGCXPQ=";
     };
-    "N-V-__8AAOKfBgBcBqShv-jh_C8RXUqrDNKgVeJTe4ZiQROr" = fetchzip {
+    "N-V-__8AAFUCCQBGdtWZXuZGHrEG2msdvZpadw2u4ZHhcADE" = fetchzip {
       name = "iterm2_themes";
-      url = "https://deps.files.ghostty.org/ghostty-themes-release-20261116-150709-494b809.tgz";
-      hash = "sha256-Uj0s3MOPzUtB6/PC5ptffRKojgatfYEn8owlw3jSyQM=";
+      url = "https://deps.files.ghostty.org/ghostty-themes-release-20261204-190047-9ad0646.tgz";
+      hash = "sha256-jAKCF60KOqVGl+p0bJMPVNTsPrV9B7JIVuwoCYRVt1M=";
     };
     "N-V-__8AAIC5lwAVPJJzxnCAahSvZTIlG-HhtOvnM1uh-66x" = fetchurl {
       url = "https://deps.files.ghostty.org/JetBrainsMono-2.304.tar.gz";
diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index 009f079e8507..b9e4544d4505 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libghostty-vt";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "ghostty-org";
     repo = "ghostty";
     tag = "vt-${finalAttrs.version}";
-    hash = "sha256-/l6pAeGSLe2+ttGl/GvJJzXdHP8rg6wPhuKeyQ42QAo=";
+    hash = "sha256-hRDIEARWdJJ46XNc8NIYT7jVFsB8dL/Vsye8zNywfoc=";
   };
 
   # ./deps.nix is "${finalAttrs.src}/deps/packages.nix"
