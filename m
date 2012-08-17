From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] virtualbox: Remove unused variable $srcroot.
Date: Fri, 17 Aug 2012 11:07:21 +0000
Message-ID: <109.patch.347e8c32a32f@nixpkgs.nixlore.dev>
In-Reply-To: <109@nixpkgs.nixlore.dev>
References: <109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109/commits/347e8c32a32fba2b9f171d109dc943173bb5cf52
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @shlevy for mentioning this.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index ddbb58e55fb7..ce81ff3bf9fe 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -85,7 +85,6 @@ in stdenv.mkDerivation {
   '';
 
   installPhase = ''
-    srcroot="$(pwd)"
     libexec=$out/libexec/virtualbox
 
     # Install VirtualBox files
