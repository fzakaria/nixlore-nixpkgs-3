From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] dnsmasq: enable structuredAttrs
Date: Sun, 27 Dec 2026 04:25:53 +0000
Message-ID: <607904.patch.3885a67cccdc@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/3885a67cccdc72f996958273b3fbfc588b89d632
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmasq/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index addaa864b535..d4ee0220b1af 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -41,16 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed '1i#include <linux/sockios.h>' -i src/dhcp.c
   '';
 
-  preBuild = ''
-    makeFlagsArray=("COPTS=${copts}")
-  '';
-
   makeFlags = [
     "DESTDIR="
     "BINDIR=$(out)/bin"
     "MANDIR=$(out)/man"
     "LOCALEDIR=$(out)/share/locale"
     "PKG_CONFIG=${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"
+    "COPTS=${copts}"
   ];
 
   enableParallelBuilding = true;
@@ -111,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
     pihole-ftl-dnsmasq = nixosTests.pihole-ftl.dnsmasq;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Integrated DNS, DHCP and TFTP server for small networks";
     homepage = "https://www.thekelleys.org.uk/dnsmasq/doc.html";
