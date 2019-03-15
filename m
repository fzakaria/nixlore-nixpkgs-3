From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coq-simple-io: 0.2 -> 1.0.0
Date: Fri, 15 Mar 2019 17:47:11 +0000
Message-ID: <57708.patch.7ca7e38c40c2@nixpkgs.nixlore.dev>
In-Reply-To: <57708@nixpkgs.nixlore.dev>
References: <57708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57708/commits/7ca7e38c40c2f6a4f29bc150506e084cbbfc1809
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coqPackages.QuickChick: 1.0.2 -> 20190311
---
 pkgs/development/coq-modules/QuickChick/default.nix |  6 +++---
 pkgs/development/coq-modules/simple-io/default.nix  | 12 +++++++-----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
index 96954eb43ace..ee1aeb1503e0 100644
--- a/pkgs/development/coq-modules/QuickChick/default.nix
+++ b/pkgs/development/coq-modules/QuickChick/default.nix
@@ -21,9 +21,9 @@ let params =
     };
     "8.8" = rec {
       preConfigure = "substituteInPlace Makefile --replace quickChickTool.byte quickChickTool.native";
-      version = "1.0.2";
-      rev = "v${version}";
-      sha256 = "1mcbsp07ra3gdcmir36pf27ig3xv8nagyfp7w5pwqi4gj9w81ffn";
+      version = "20190311";
+      rev = "22af9e9a223d0038f05638654422e637e863b355";
+      sha256 = "00rnr19lg6lg0haq1sy4ld38p7imzand6fc52fvfq27gblxkp2aq";
       buildInputs = with coq.ocamlPackages; [ ocamlbuild num ];
       propagatedBuildInputs = [ coq-ext-lib simple-io ];
     };
diff --git a/pkgs/development/coq-modules/simple-io/default.nix b/pkgs/development/coq-modules/simple-io/default.nix
index b945e7c9a866..6ed343952f21 100644
--- a/pkgs/development/coq-modules/simple-io/default.nix
+++ b/pkgs/development/coq-modules/simple-io/default.nix
@@ -1,18 +1,20 @@
-{ stdenv, fetchFromGitHub, coq }:
+{ stdenv, fetchFromGitHub, coq, coq-ext-lib }:
 
 stdenv.mkDerivation rec {
-  version = "0.2";
+  version = "1.0.0";
   name = "coq${coq.coq-version}-simple-io-${version}";
   src = fetchFromGitHub {
     owner = "Lysxia";
     repo = "coq-simple-io";
     rev = version;
-    sha256 = "1sbcf57gn134risiicpbxsf4kbzdq7klfn4vn8525kahlr82l65f";
+    sha256 = "06gnbl8chv6ig18rlxnp8gg0np6863kxd7j15h46q0v1cnpx84lp";
   };
 
   buildInputs = [ coq ] ++ (with coq.ocamlPackages; [ ocaml ocamlbuild ]);
 
-  doCheck = !stdenv.lib.versionAtLeast coq.coq-version "8.9";
+  propagatedBuildInputs = [ coq-ext-lib ];
+
+  doCheck = true;
   checkTarget = "test";
 
   installFlags = [ "COQLIB=$(out)/lib/coq/${coq.coq-version}/" ];
@@ -26,7 +28,7 @@ stdenv.mkDerivation rec {
   };
 
   passthru = {
-    compatibleCoqVersions = v: stdenv.lib.versionAtLeast v "8.6";
+    compatibleCoqVersions = v: stdenv.lib.versionAtLeast v "8.7";
   };
 
 }
