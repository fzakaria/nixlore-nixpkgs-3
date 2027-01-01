From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] coreboot-utils: use same source as coreboot-toolchain
Date: Fri, 01 Jan 2027 15:04:02 +0000
Message-ID: <610183.patch.01feafd1aa81@nixpkgs.nixlore.dev>
In-Reply-To: <610183@nixpkgs.nixlore.dev>
References: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183/commits/01feafd1aa8169e7fdca21231265afe2608a8088
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 6b48d92fbde9..9b91a05957de 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -14,11 +14,11 @@
   gnused,
   file,
   buildEnv,
+  coreboot-toolchain,
 }:
 
 let
-  version = "26.09";
-
+  version = coreboot-toolchain.i386.version;
   commonMeta = {
     description = "Various coreboot-related tools";
     homepage = "https://www.coreboot.org";
@@ -43,12 +43,7 @@ let
       finalAttrs:
       {
         inherit pname version;
-
-        src = fetchgit {
-          url = "https://review.coreboot.org/coreboot";
-          rev = finalAttrs.version;
-          hash = "sha256-Uf+XrL7dU+lsXaKtnWQUfQdJjayNiU2q86jW8QVyacE=";
-        };
+        inherit (coreboot-toolchain.i386) src;
 
         enableParallelBuilding = true;
 
