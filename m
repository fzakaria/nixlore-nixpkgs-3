From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] samba4: security update, CVE-2014-8143
Date: Sun, 08 Feb 2015 19:21:30 +0000
Message-ID: <6237.patch.100f4a466060@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/100f4a46606005eac0bb4d4411f1547cb6d7ff5f
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: samba4_light fails just as before.
CC maintainer @wkennington.
---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 4857ecdbafea..0fece7e39ac4 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -31,14 +31,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "samba-4.1.14";
+  name = "samba-4.1.16";
 
   src = fetchurl {
     urls = [
       "http://samba.org/samba/ftp/stable/${name}.tar.gz"
       "http://distfiles.exherbo.org/distfiles/${name}.tar.gz"
     ];
-    sha256 = "1ficvglapxcw4zrgwkmmjbprsqrxks3ii29nblsr4wlrram4p8ay";
+    sha256 = "0yx840qg5q6syq81439v3pbwawacm7nwnnvph85za9gsgcb9r80j";
   };
 
   patches = [ ./4.x-no-persistent-install.patch ];
