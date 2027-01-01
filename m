From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 12.12.0 -> 12.13.0
Date: Fri, 01 Jan 2027 00:42:34 +0000
Message-ID: <610001.patch.a8bd267204c0@nixpkgs.nixlore.dev>
In-Reply-To: <610001@nixpkgs.nixlore.dev>
References: <610001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610001/commits/a8bd267204c0be596bd3fffd270aa244dfbb3fd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 96a76fe6e137..aa6638c1d57b 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.12.0";
+  version = "12.13.0";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jCMfyN6bfon86boLmHavDQAAuCtBg2YmduTGGJ6mqiM=";
+    hash = "sha256-yK5RuHITIvPnmN8AH26fVFE18ibVoo0194Du6Bx72Vo=";
   };
 
   enableParallelBuilding = true;
