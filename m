From: "Johannes Kleine" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_adminer:_6.3.1_=E2=86=92_6.3.4?=
Date: Wed, 09 Dec 2026 21:37:50 +0000
Message-ID: <600033.patch.8c5e6a22a99a@nixpkgs.nixlore.dev>
In-Reply-To: <600033@nixpkgs.nixlore.dev>
References: <600033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600033/commits/8c5e6a22a99ab2a1a1c14eb4f7ebbc8d49f73c6f
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vrana/adminer/releases/tag/v6.3.2
https://github.com/vrana/adminer/releases/tag/v6.3.3
https://github.com/vrana/adminer/releases/tag/v6.3.4

CVE-2026-109347
CVE-2026-145605
CVE-2026-100697
GHSA-g58q-jvwr-x3pg
GHSA-ppcf-545x-q33p
---
 pkgs/by-name/ad/adminer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index ce20bc1b8221..00a682f72bd7 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adminer";
-  version = "6.3.1";
+  version = "6.3.4";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-QR/oifyH5JOmyZrs0O0OWkgr1yt87GFLQLZqBlz2OWo=";
+    hash = "sha256-qPb4X4LIbWgnEdiXVGR6bCxsMbhZbXCnuy0Y4nu3Li8=";
   };
 
   nativeBuildInputs = [
