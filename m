From: "Kim Burgess" <kim@acaprojects.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba: 0.10.1 -> 0.11.0
Date: Thu, 12 Dec 2019 01:27:48 +0000
Message-ID: <75542.patch.90f84bc5dd89@nixpkgs.nixlore.dev>
In-Reply-To: <75542@nixpkgs.nixlore.dev>
References: <75542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75542/commits/90f84bc5dd89e78aafbc054e73aafa8394f21b73
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ameba/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ameba/default.nix b/pkgs/development/tools/ameba/default.nix
index 1361dedde3c2..5ac6c5afa913 100644
--- a/pkgs/development/tools/ameba/default.nix
+++ b/pkgs/development/tools/ameba/default.nix
@@ -1,14 +1,14 @@
 { stdenv, lib, fetchFromGitHub, crystal, shards }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "ameba";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner  = "crystal-ameba";
     repo   = "ameba";
-    rev    = "v0.10.1";
-    sha256 = "0dcw7px7g0c5pxpdlirhirqzhcc7gdwdfiwb9kgm4x1k74ghjgxq";
+    rev    = "v${version}";
+    sha256 = "0zjv59f555q2w8ahrvmpdzasrifwjgr0mk6rly9yss4ab3rj8cy2";
   };
 
   nativeBuildInputs = [ crystal shards ];
