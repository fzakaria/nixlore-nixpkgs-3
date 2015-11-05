From: "michael bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: add undionly.kpxe so the output
Date: Thu, 05 Nov 2015 14:11:23 +0000
Message-ID: <10835.patch.9f346896584b@nixpkgs.nixlore.dev>
In-Reply-To: <10835@nixpkgs.nixlore.dev>
References: <10835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10835/commits/9f346896584b6da351fd644212c015fd480f3a32
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its needed to chainload iPXE from normal PXE
---
 pkgs/tools/misc/ipxe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
index 345e36fed711..ec9458e70aeb 100644
--- a/pkgs/tools/misc/ipxe/default.nix
+++ b/pkgs/tools/misc/ipxe/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   installPhase =
     ''
       mkdir $out
-      cp bin/ipxe.dsk bin/ipxe.usb bin/ipxe.iso bin/ipxe.lkrn $out
+      cp bin/ipxe.dsk bin/ipxe.usb bin/ipxe.iso bin/ipxe.lkrn bin/undionly.kpxe $out
     '';
 
   meta = with stdenv.lib;
