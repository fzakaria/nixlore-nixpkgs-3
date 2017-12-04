From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ed: Fix output directories by not setting DESTDIR. Fixes #32150
Date: Mon, 04 Dec 2017 17:29:08 +0000
Message-ID: <32315.patch.c328666fd42f@nixpkgs.nixlore.dev>
In-Reply-To: <32315@nixpkgs.nixlore.dev>
References: <32315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32315/commits/c328666fd42f992fb459d50c4f5b7e9c2d0757df
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ed/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
index ee5afe500efe..3b0e84abd531 100644
--- a/pkgs/applications/editors/ed/default.nix
+++ b/pkgs/applications/editors/ed/default.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
     */
   doCheck = !(hostPlatform.isDarwin || hostPlatform != buildPlatform);
 
-  installFlags = [ "DESTDIR=$(out)" ];
-
   configureFlags = [
     "--exec-prefix=${stdenv.cc.targetPrefix}"
     "CC=${stdenv.cc.targetPrefix}cc"
