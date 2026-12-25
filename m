From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnsmasq: enable structuredAttrs
Date: Fri, 25 Dec 2026 19:14:22 +0000
Message-ID: <607343.patch.1a14885b15f8@nixpkgs.nixlore.dev>
In-Reply-To: <607343@nixpkgs.nixlore.dev>
References: <607343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607343/commits/1a14885b15f87021d6a364435b3a0ba6d275abe6
X-GitHub-Login: SFrijters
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
