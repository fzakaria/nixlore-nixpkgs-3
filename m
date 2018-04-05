From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-auth: unstable-2017-07-24 -> unstable-2018-04-04
Date: Thu, 05 Apr 2018 10:31:44 +0000
Message-ID: <38457.patch.c86b179b5f31@nixpkgs.nixlore.dev>
In-Reply-To: <38457@nixpkgs.nixlore.dev>
References: <38457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38457/commits/c86b179b5f31180c6327f2eaa489ee13e1ad0629
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also re-enable for continuity on stable branch. this (perhaps final) release
should at least *work* with the rest of release-17.09 but will probably
see no further development and should remain "dropped" in master.
---
 pkgs/tools/admin/aws-auth/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/admin/aws-auth/default.nix b/pkgs/tools/admin/aws-auth/default.nix
index 9f36a6403a17..3becf31bd7d4 100644
--- a/pkgs/tools/admin/aws-auth/default.nix
+++ b/pkgs/tools/admin/aws-auth/default.nix
@@ -1,25 +1,23 @@
-{ stdenv, fetchFromGitHub, makeWrapper, jq, awscli }:
+{ stdenv, fetchFromGitHub, makeWrapper, jq, awscli, openssl }:
 
 stdenv.mkDerivation rec {
-  version = "unstable-2017-07-24";
+  version = "unstable-2018-04-04";
   name = "aws-auth-${version}";
 
   src = fetchFromGitHub {
     owner = "alphagov";
     repo = "aws-auth";
-    rev = "5a4c9673f9f00ebaa4bb538827e1c2f277c475e1";
-    sha256 = "095j9zqxra8hi2iyz0y4azs9yigy5f6alqkfmv180pm75nbc031g";
+    rev = "03e3eb2a0e89c6d55f0721462a6bc077aa4668bf";
+    sha256 = "0r89kvkcjsz6v9r2pk45v82v623y334b0hfvdvzfnls3j7d23m2p";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  dontBuild = true;
-
   # copy script and set $PATH
   installPhase = ''
     install -D $src/aws-auth.sh $out/bin/aws-auth
     wrapProgram $out/bin/aws-auth \
-      --prefix PATH : ${stdenv.lib.makeBinPath [ awscli jq ]}
+      --prefix PATH : ${stdenv.lib.makeBinPath [ awscli jq openssl ]}
   '';
 
   meta = {
