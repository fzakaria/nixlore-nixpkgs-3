From: "Tom" <thomasf@blinkbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [SECURITY] Update git to 2.1.4
Date: Fri, 19 Dec 2014 14:08:33 +0000
Message-ID: <5397.patch.7800270ae498@nixpkgs.nixlore.dev>
In-Reply-To: <5397@nixpkgs.nixlore.dev>
References: <5397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5397/commits/7800270ae4989e542895c3c869be94fb5468e8fd
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes CVE-2014-9390

http://article.gmane.org/gmane.linux.kernel/1853266
---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 69e88f32c41d..73e2565e457e 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -10,7 +10,7 @@
 
 let
 
-  version = "2.1.3";
+  version = "2.1.4";
 
   svn = subversionClient.override { perlBindings = true; };
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "0mvgvr2hz25p49dhhizcw9591f2h17y2699mpmndis3kzap0c6zy";
+    sha256 = "0gh57mfxz1qrxzfp1lpcaqswhixc246kmajlf0db7g0cn6wnhjd0";
   };
 
   patches = [
