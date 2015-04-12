From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] mingw-w64: Update to new upstream version 4.0.0.
Date: Sun, 12 Apr 2015 06:45:37 +0000
Message-ID: <7334.patch.adb575f8b282@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/adb575f8b28283eaef150568011d2a2074da6c70
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/os-specific/windows/mingw-w64/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 27a026e80cae..d46638d945eb 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -5,14 +5,14 @@
 
 let
   name = "mingw-w64-${version}";
-  version = "3.3.0";
+  version = "4.0.0";
 in
 stdenv.mkDerivation (rec {
   inherit name;
 
   src = fetchurl {
     url = "mirror://sourceforge/mingw-w64/mingw-w64-v${version}.tar.bz2";
-    sha256 = "1vzw86vg02h0yq8f4fhxdpf79h3k3il7nvj5n1igbbgrcnm4sxj4";
+    sha256 = "0wjcvfj8r545vm1393c09msm27g0pvk697qx2m265847pscq85v3";
   };
 } //
 (if onlyHeaders then {
