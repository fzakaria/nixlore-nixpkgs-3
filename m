From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mold-unwrapped: 3.0.0 -> 3.1.0
Date: Thu, 31 Dec 2026 13:01:32 +0000
Message-ID: <609808.patch.bf9f299ccc18@nixpkgs.nixlore.dev>
In-Reply-To: <609808@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808/commits/bf9f299ccc184a2b81d6d22e1f9a142a39be38dd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mold-wrapper.so` is now embedded in the `mold` binary and no longer needs to be installed separately.

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 808d5454e101..861e3023394a 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -20,17 +20,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mold-unwrapped";
-  version = "3.0.0";
+  version = "3.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rui314";
     repo = "mold";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XigEJb7wv46XuzT9s83pllLxCqN0Va3ZN7P/Ch9qXsY=";
+    hash = "sha256-t4XqrvX90e0/Axj/LZPpNIEVUl8sBUHk1HnZkzUMOSQ=";
   };
 
-  cargoHash = "sha256-DgCFmTz+qulwXu1Oax8gBnc/6HIT6TlY8+xzBRGFvu0=";
+  cargoHash = "sha256-YtWYaBy1HgkSVxwc/OTlhZI4WKwp9oA9BnemXka8C2Y=";
 
   strictDeps = true;
 
@@ -48,11 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     ln -s $out/bin/{,ld.}mold
 
-    ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      mkdir -p $out/lib/mold
-      mv $out/lib/mold-wrapper.so $out/lib/mold
-    ''}
-
     installManPage docs/mold.1
     ln -s $out/share/man/man1/{,ld.}mold.1.gz
   '';
