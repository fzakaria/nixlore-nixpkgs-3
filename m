From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-pam: 1.7.2 -> 1.7.3
Date: Tue, 15 Dec 2026 20:56:36 +0000
Message-ID: <602951.patch.8db7aa7ce64e@nixpkgs.nixlore.dev>
In-Reply-To: <602951@nixpkgs.nixlore.dev>
References: <602951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602951/commits/8db7aa7ce64e98cdec586b96c12f5f9303aeebe5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da11e2726a0b7a7b9b3514b4771a0078d22b007e)
(cherry picked from commit 2f49c56b9ed99138c8b01d2ba6b5f300b002a91d)
---
 pkgs/by-name/li/linux-pam/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 0da213b857c0..ee4f86c4e5e2 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPackages,
   fetchFromGitHub,
-  fetchpatch,
   flex,
   db4,
   gettext,
@@ -34,25 +33,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-pam";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "linux-pam";
     repo = "linux-pam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V3XQqolinh+MqUefMDYJF9zP4fBJTHc7YKN+NEGjx1g=";
+    hash = "sha256-K/LgnUNQSInQRNOxkw46yOOXhjd7zIV2T6GB1KrYZso=";
   };
 
   __structuredAttrs = true;
 
-  patches = [
-    (fetchpatch {
-      name = "secure-opendir-fix-error-handling.patch";
-      url = "https://github.com/linux-pam/linux-pam/commit/dd62bac17221911106de165607c6925ea54b18d1.patch?full_index=1";
-      hash = "sha256-ddgDYdVfdXfTaMFV1hO3RJX9w1NHmE7yi3PxsHOdpvY=";
-    })
-  ];
-
   # patching unix_chkpwd is required as the nix store entry does not have the necessary bits
   postPatch = ''
     substituteInPlace modules/module-meson.build \
