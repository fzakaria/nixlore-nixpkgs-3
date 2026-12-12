From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] sequoia-sq: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:34 +0000
Message-ID: <601400.patch.8bb8fa687a29@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/8bb8fa687a2940be243dcb63798fe13790fbfa62
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151934.js0Vbzgep0y61GMW0uvoZjrukzdbztfpoL8QWbEmEI8@z>

---
 pkgs/by-name/se/sequoia-sq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index f501bbba2a0b..8d908e5291bf 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitLab,
   lib,
-  nettle,
+  nettle_3,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     openssl
     sqlite
-    nettle
+    nettle_3
   ];
 
   # Needed for tests to be able to create a ~/.local/share/sequoia directory
