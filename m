From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 12.11.3 -> 12.12.0
Date: Wed, 16 Dec 2026 13:26:35 +0000
Message-ID: <603200.patch.0a9d6232d1af@nixpkgs.nixlore.dev>
In-Reply-To: <603200@nixpkgs.nixlore.dev>
References: <603200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603200/commits/0a9d6232d1af0763622bc9a7bbf286fb5345b74f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 6e1b9bb9c472..96a76fe6e137 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.11.3";
+  version = "12.12.0";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-zWSgmHy27pGp9mvA0+vSB9COU+XPHGv55yvPuwAzq5c=";
+    hash = "sha256-jCMfyN6bfon86boLmHavDQAAuCtBg2YmduTGGJ6mqiM=";
   };
 
   enableParallelBuilding = true;
