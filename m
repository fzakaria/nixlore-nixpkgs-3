From: "Volth" <volth@webmaster.ms>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] qemu: 2.8.1 -> 2.8.1.1
Date: Thu, 01 Jun 2017 15:10:03 +0000
Message-ID: <26300.patch.bfff24189cae@nixpkgs.nixlore.dev>
In-Reply-To: <26300@nixpkgs.nixlore.dev>
References: <26300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26300/commits/bfff24189cae0bf6eceacd5c3e4d8464ba72b895
X-GitHub-Login: cynic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 8a7b00539c1d..e0c21e6a0eae 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -16,7 +16,7 @@
 
 with stdenv.lib;
 let
-  version = "2.8.1";
+  version = "2.8.1.1";
   audio = optionalString (hasSuffix "linux" stdenv.system) "alsa,"
     + optionalString pulseSupport "pa,"
     + optionalString sdlSupport "sdl,";
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://wiki.qemu.org/download/qemu-${version}.tar.bz2";
-    sha256 = "1kdv8aa800rbsz9qnm4saw79vr052p83by21ryah68ics9z4r3h1";
+    sha256 = "0f1nbnjpsy6v3ca1hxkpzwg5h4avjk6bwi7dh565pzxr3y5b2apn";
   };
 
   buildInputs =
