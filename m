From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtkit: cleanup
Date: Sat, 11 Apr 2020 21:11:52 +0000
Message-ID: <85030.patch.363004c7eb20@nixpkgs.nixlore.dev>
In-Reply-To: <85030@nixpkgs.nixlore.dev>
References: <85030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85030/commits/363004c7eb201d969041b559737ccfe13fdd275a
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtkit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtkit/default.nix b/pkgs/os-specific/linux/rtkit/default.nix
index 1b1e99e752ba..ef38eac8af98 100644
--- a/pkgs/os-specific/linux/rtkit/default.nix
+++ b/pkgs/os-specific/linux/rtkit/default.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchurl, fetchpatch, pkgconfig, dbus, libcap }:
 
 stdenv.mkDerivation rec {
-  name = "rtkit-0.11";
+  pname = "rtkit";
+  version = "0.11";
 
   src = fetchurl {
     url = "http://0pointer.de/public/${name}.tar.xz";
