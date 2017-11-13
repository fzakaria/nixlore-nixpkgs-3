From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] sbt: 1.0.2 -> 1.0.3
Date: Mon, 13 Nov 2017 04:21:46 +0000
Message-ID: <31585.patch.05be9f3edd4a@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/05be9f3edd4a8d999055e874cccaff0b64dd4c74
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eae5dfe134355ee14fff71cb4eff1c8b9d80815f)
---
 pkgs/development/tools/build-managers/sbt/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index e5f68365e427..134aa859091c 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchurl, jre }:
+{ stdenv, fetchurl, jre, bc }:
 
 stdenv.mkDerivation rec {
   name = "sbt-${version}";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchurl {
     urls = [
@@ -10,13 +10,18 @@ stdenv.mkDerivation rec {
       "https://github.com/sbt/sbt/releases/download/v${version}/sbt-${version}.tgz"
       "https://cocl.us/sbt-${version}.tgz"
     ];
-    sha256 = "1w1f6nsdq3inxhqhy69mgljfjr51n1v1s8i51gcg11rd2bc67w63";
+    sha256 = "041cv25gxqsi3rlglw5d8aqgdzb6y5ak3f52dwqvzrrj854vyx13";
   };
 
   patchPhase = ''
     echo -java-home ${jre.home} >>conf/sbtopts
+
+    substituteInPlace bin/sbt-launch-lib.bash \
+      --replace "| bc)" "| ${bc}/bin/bc)"
   '';
 
+  buildInputs = [ bc ];
+
   installPhase = ''
     mkdir -p $out/share/sbt $out/bin
     cp -ra . $out/share/sbt
