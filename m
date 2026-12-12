From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] sequoia-sqv: pin nettle_3
Date: Sat, 12 Dec 2026 15:20:45 +0000
Message-ID: <601400.patch.bbfb2100dc27@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/bbfb2100dc2722410872a1d66234172dce357b57
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152045._HJADeicV2hMBXMsUwwnut2VAgo0IVVKhRL9Z4WOl0g@z>

---
 pkgs/by-name/se/sequoia-sqv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sqv/package.nix b/pkgs/by-name/se/sequoia-sqv/package.nix
index 25f660d792df..e271671df08e 100644
--- a/pkgs/by-name/se/sequoia-sqv/package.nix
+++ b/pkgs/by-name/se/sequoia-sqv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitLab,
-  nettle,
+  nettle_3,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle
+    nettle_3
   ];
   # Install shell completion files and manual pages. Unfortunately it is hard to
   # predict the paths to all of these files generated during the build, and it
