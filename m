From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coquelicot: 3.0.2 -> 3.0.3
Date: Fri, 26 Jul 2019 16:32:41 +0000
Message-ID: <65424.patch.48695a50adb0@nixpkgs.nixlore.dev>
In-Reply-To: <65424@nixpkgs.nixlore.dev>
References: <65424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65424/commits/48695a50adb052290b0db8868ffa0a5fca321841
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures compatibility with Coq 8.10
---
 .../coq-modules/coquelicot/default.nix        | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
index e316a8b792da..3b916b5e40bb 100644
--- a/pkgs/development/coq-modules/coquelicot/default.nix
+++ b/pkgs/development/coq-modules/coquelicot/default.nix
@@ -1,10 +1,23 @@
 { stdenv, fetchurl, which, coq, ssreflect }:
 
+let param =
+  if stdenv.lib.versionAtLeast coq.coq-version "8.8"
+  then {
+    version = "3.0.3";
+    uid = "38105";
+    sha256 = "0y52lqx1jphv6fwf0d702vzprxmfmxggnh1hy3fznxyl4isfpg4j";
+  } else {
+    version = "3.0.2";
+    uid = "37523";
+    sha256 = "1biia7nfqf7vaqq5gmykl4rwjyvrcwss6r2jdf0in5pvp2rnrj2w";
+  }
+; in
+
 stdenv.mkDerivation {
-  name = "coq${coq.coq-version}-coquelicot-3.0.2";
+  name = "coq${coq.coq-version}-coquelicot-${param.version}";
   src = fetchurl {
-    url = "https://gforge.inria.fr/frs/download.php/file/37523/coquelicot-3.0.2.tar.gz";
-    sha256 = "1biia7nfqf7vaqq5gmykl4rwjyvrcwss6r2jdf0in5pvp2rnrj2w";
+    url = "https://gforge.inria.fr/frs/download.php/file/${param.uid}/coquelicot-${param.version}.tar.gz";
+    inherit (param) sha256;
   };
 
   nativeBuildInputs = [ which ];
@@ -24,7 +37,7 @@ stdenv.mkDerivation {
   };
 
   passthru = {
-    compatibleCoqVersions = v: builtins.elem v [ "8.5" "8.6" "8.7" "8.8" "8.9" ];
+    compatibleCoqVersions = v: builtins.elem v [ "8.5" "8.6" "8.7" "8.8" "8.9" "8.10" ];
   };
 
 }
