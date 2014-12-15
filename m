From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uclibc: fix url, update
Date: Mon, 15 Dec 2014 02:36:24 +0000
Message-ID: <5338.patch.7021f1e25cd4@nixpkgs.nixlore.dev>
In-Reply-To: <5338@nixpkgs.nixlore.dev>
References: <5338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5338/commits/7021f1e25cd4f4194763cfe3d89a30786de96a9e
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uclibc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/uclibc/default.nix b/pkgs/os-specific/linux/uclibc/default.nix
index 169733112054..1b866711225d 100644
--- a/pkgs/os-specific/linux/uclibc/default.nix
+++ b/pkgs/os-specific/linux/uclibc/default.nix
@@ -48,12 +48,12 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "uclibc-0.9.34-pre-20141029" + stdenv.lib.optionalString (cross != null)
+  name = "uclibc-0.9.34-pre-20141215" + stdenv.lib.optionalString (cross != null)
     ("-" + cross.config);
 
   src = fetchurl {
-    url = http://www.uclibc.org/downloads/snapshots/uClibc-20141029.tar.bz2;
-    sha256 = "018r3bhw1jyyihmm5xxq1psl3r5yx02a57p8qxvay3vvzxn2cvzm";
+    url = http://www.uclibc.org/downloads/snapshots/uClibc-20141215.tar.bz2;
+    sha256 = "07d1fmnc2yapfhhadr5c8q7591xqxxqmiicmcgcn8sqmaxppzp5f";
   };
 
   # 'ftw' needed to build acl, a coreutils dependency
