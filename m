From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenvLinux: Number stdenv bootstrap stages
Date: Wed, 26 Apr 2017 10:18:58 +0000
Message-ID: <25240.patch.8080739bb880@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240/commits/8080739bb8805391e402d595c3729c32d61b9170
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it much easier to inspect what's included in a particular stdenv
stage.
---
 pkgs/stdenv/linux/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index fe685a1e77ce..9985647ad965 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -47,13 +47,13 @@ let
   # the bootstrap.  In all stages, we build an stdenv and the package
   # set that can be built with that stdenv.
   stageFun = prevStage:
-    { name, overrides ? (self: super: {}), extraBuildInputs ? [] }:
+    { name, stageNum, overrides ? (self: super: {}), extraBuildInputs ? [] }:
 
     let
 
       thisStdenv = import ../generic {
         inherit system config extraBuildInputs;
-        name = "stdenv-linux-boot";
+        name = "stdenv-linux-boot-stage${stageNum}";
         preHook =
           ''
             # Don't patch #!/interpreter because it leads to retained
@@ -119,6 +119,7 @@ in
   # because we need a stdenv to build the GCC wrapper and fetchurl.
   (prevStage: stageFun prevStage {
     name = null;
+    stageNum = "0";
 
     overrides = self: super: {
       # We thread stage0's stdenv through under this name so downstream stages
@@ -159,6 +160,7 @@ in
   # overrides attribute and the inherit syntax.
   (prevStage: stageFun prevStage {
     name = "bootstrap-gcc-wrapper";
+    stageNum = "1";
 
     # Rebuild binutils to use from stage2 onwards.
     overrides = self: super: {
@@ -181,6 +183,7 @@ in
   # compiling our own Glibc.
   (prevStage: stageFun prevStage {
     name = "bootstrap-gcc-wrapper";
+    stageNum = "2";
 
     overrides = self: super: {
       inherit (prevStage)
@@ -197,6 +200,7 @@ in
   # binutils and rest of the bootstrap tools, including GCC.
   (prevStage: stageFun prevStage {
     name = "bootstrap-gcc-wrapper";
+    stageNum = "3";
 
     overrides = self: super: rec {
       inherit (prevStage)
@@ -224,6 +228,7 @@ in
   # still from the bootstrap tools.
   (prevStage: stageFun prevStage {
     name = "";
+    stageNum = "4";
 
     overrides = self: super: {
       # Zlib has to be inherited and not rebuilt in this stage,
