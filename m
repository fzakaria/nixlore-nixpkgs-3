From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] s6-portable-utils: Retry of Darwin gcc
Date: Sun, 05 Mar 2017 22:40:13 +0000
Message-ID: <23543.patch.4c42fac49368@nixpkgs.nixlore.dev>
In-Reply-To: <23543@nixpkgs.nixlore.dev>
References: <23543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23543/commits/4c42fac49368cbc15e21b9ed2464766470a32dcc
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/s6-portable-utils/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/s6-portable-utils/default.nix b/pkgs/tools/misc/s6-portable-utils/default.nix
index 357600e8d4f6..0b92b543f84e 100644
--- a/pkgs/tools/misc/s6-portable-utils/default.nix
+++ b/pkgs/tools/misc/s6-portable-utils/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, skalibs }:
+{ stdenv, fetchFromGitHub, skalibs, gcc }:
 
 stdenv.mkDerivation rec {
   name = "s6-portable-utils-${version}";
@@ -12,7 +12,10 @@ stdenv.mkDerivation rec {
   };
 
   dontDisableStatic = true;
-
+  
+  # Darwin Support, optional isDarwin failed
+  nativeBuildInputs = [ gcc ];
+    
   configureFlags = [
     "--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs}/include"
