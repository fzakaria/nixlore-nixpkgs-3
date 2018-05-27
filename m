From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fetchurl: support meta and passthru attributes
Date: Sun, 27 May 2018 18:39:53 +0000
Message-ID: <41147.patch.5136fae09edf@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/5136fae09edfb7aad0fa4fdb8a0cc6c149b23853
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix         | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index d04907b70f4d..8ceb50ac5054 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -1,4 +1,4 @@
-{ system, lib, fetchurlCurl }:
+{ system, stdenvNoCC, lib, fetchurlCurl }:
 { # URL to fetch.
   url ? ""
 
@@ -66,7 +66,7 @@ let
     else throw "fetchurl requires a hash for fixed-output derivation: ${url}";
   name_ = baseNameOf (toString url);
 in
-derivation {
+stdenvNoCC.mkDerivation {
   builder = "builtin:fetchurl";
   preferLocalBuild = true;
   impureEnvVars = [
@@ -84,4 +84,7 @@ derivation {
   outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
   urls = [ url ];
   name = name_;
+
+  inherit meta;
+  inherit passthru;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160a731118c2..358cb71519df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -215,7 +215,7 @@ with pkgs;
 
   # `fetchurl' downloads a file from the network.
   fetchurl = import ../build-support/fetchurl/default.nix {
-    inherit system lib fetchurlCurl;
+    inherit system lib stdenvNoCC fetchurlCurl;
   };
 
   fetchRepoProject = callPackage ../build-support/fetchrepoproject { };
