From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkbashisms: fixup
Date: Sun, 14 May 2017 04:46:21 +0000
Message-ID: <25773.patch.f0e55c29edd4@nixpkgs.nixlore.dev>
In-Reply-To: <25773@nixpkgs.nixlore.dev>
References: <25773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25773/commits/f0e55c29edd427bcaf99259bf27ab84d979ad4fb
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adds version to name
- also adds "unix" as platform (anything with perl should work)
---
 pkgs/development/tools/misc/checkbashisms/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/checkbashisms/default.nix b/pkgs/development/tools/misc/checkbashisms/default.nix
index b00b9cc9910b..bf7517a1b70b 100644
--- a/pkgs/development/tools/misc/checkbashisms/default.nix
+++ b/pkgs/development/tools/misc/checkbashisms/default.nix
@@ -2,11 +2,12 @@
 stdenv.mkDerivation rec {
   inherit perl;
 
-  name = "checkbashisms";
+  pname = "checkbashisms";
   version = "2.0.0.2";
+  name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/checkbaskisms/${version}/${name}";
+    url = "mirror://sourceforge/project/checkbaskisms/${version}/${pname}";
     sha256 = "1vm0yykkg58ja9ianfpm3mgrpah109gj33b41kl0jmmm11zip9jd";
   };
 
@@ -28,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = http://sourceforge.net/projects/checkbaskisms/;
     description = "Check shell scripts for non-portable syntax";
     license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
