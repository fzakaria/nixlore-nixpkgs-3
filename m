From: "jammerful" <jammerful@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: fixed-output derivation to avoid rebuilds
Date: Tue, 05 Sep 2017 19:51:02 +0000
Message-ID: <29030.patch.d0453f8ff2be@nixpkgs.nixlore.dev>
In-Reply-To: <29030@nixpkgs.nixlore.dev>
References: <29030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29030/commits/d0453f8ff2bef0a789a768ebac3fada03dcfff85
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see also #27754 (comment) for motivation.
---
 .../tools/continuous-integration/jenkins/default.nix      | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index 5c1c586fb901..046acf800fce 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -9,9 +9,13 @@ stdenv.mkDerivation rec {
     sha256 = "1hmj5f14qpq58018q2jmdd4j36v2idsbb9caiakxfy08gppzhz00";
   };
 
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "11vy3wsc9b45146ninynq18ip2d99wfbl2sas9h1i418jxw88lf5";
+
   buildCommand = ''
-    mkdir -p "$out/webapps"
-    cp "$src" "$out/webapps/jenkins.war"
+    mkdir -p "$out/webapps/"
+    ln -s "${src}" "$out/webapps/jenkins.war"
   '';
 
   meta = with stdenv.lib; {
