From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unbound: 1.9.3 -> 1.9.4 (CVE-2019-16866)
Date: Fri, 04 Oct 2019 09:58:03 +0000
Message-ID: <70375.patch.f973bf8ff282@nixpkgs.nixlore.dev>
In-Reply-To: <70375@nixpkgs.nixlore.dev>
References: <70375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70375/commits/f973bf8ff282335ec11e9a3dc3c2eb605c6b8e23
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nlnetlabs.nl/downloads/unbound/CVE-2019-16866.txt
(cherry picked from commit b6a315cac4cfbb9a1b86cc636079cf39c4cdfd4c)
---
 pkgs/tools/networking/unbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index ebfc231f3127..296df80483c8 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "unbound-${version}";
-  version = "1.9.3";
+  version = "1.9.4";
 
   src = fetchurl {
     url = "https://unbound.net/downloads/${pname}-${version}.tar.gz";
-    sha256 = "1ykdy62sgzv33ggkmzwx2h0ifm7hyyxyfkb4zckv7gz4f28xsm8v";
+    sha256 = "1c2bjm13x8bkw0ds1mhn9ivd2gzmfrb0x5y76bkz09a04bxjagix";
   };
 
   outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
