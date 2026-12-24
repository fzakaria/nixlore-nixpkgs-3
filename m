From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] go_1_27: 1.27.4 -> 1.27.5
Date: Thu, 24 Dec 2026 09:41:41 +0000
Message-ID: <606832.patch.2185fbc53bf2@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/2185fbc53bf2520e4c8b07b6d265cb2ae4441d38
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094141.4-DExXXtS9ItKNRgdzBRiUS21sfg76q8OSN9tiPVvto@z>

changelog: https://go.dev/doc/devel/release#go1.27.minor
diff: https://github.com/golang/go/compare/go1.27.4...go1.27.5

Fixes: CVE-2026-97048, CVE-2026-97050, CVE-2026-97049, CVE-2026-97044,
CVE-2026-97047, CVE-2026-97053

(cherry picked from commit 766577bb85de60464be05b253181cc3758933ab2)
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 3e398bef7a3e..bc7321a20d67 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -8,10 +8,10 @@ let
   mkGoDerivation = callPackage ./generic.nix { };
 in
 mkGoDerivation (finalAttrs: {
-  version = "1.27.4";
+  version = "1.27.5";
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-c8+4VxrsDAEXdofbhxY9Rqog6XeWcncokaoXZU2aYJk=";
+    hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
   };
   patches = [
     # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
