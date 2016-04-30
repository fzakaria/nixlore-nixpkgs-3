From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] casperjs: update to 1.1.1
Date: Sat, 30 Apr 2016 10:26:59 +0000
Message-ID: <15099.patch.52ec8e2ce4bb@nixpkgs.nixlore.dev>
In-Reply-To: <15099@nixpkgs.nixlore.dev>
References: <15099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15099/commits/52ec8e2ce4bb4c7cff40571258b148650039b1f9
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/casperjs/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/casperjs/default.nix b/pkgs/development/tools/casperjs/default.nix
index 5b4b8cc752d9..021bbac8b7ce 100644
--- a/pkgs/development/tools/casperjs/default.nix
+++ b/pkgs/development/tools/casperjs/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, phantomjs, python, nodePackages }:
 
-let version = "1.0.0-RC5";
+let version = "1.1.1";
 
 in stdenv.mkDerivation rec {
 
@@ -10,7 +10,7 @@ in stdenv.mkDerivation rec {
     owner = "casperjs";
     repo = "casperjs";
     rev = version;
-    sha256 = "10b25jmh9zmlp77h0p3n9d6bnl3wn4iv3h3qnsrgijfszxyh0wgw";
+    sha256 = "187prrm728xpn0nx9kxfxa4fwd7w25z78nsxfk6a6kl7c5656jpz";
   };
 
   buildInputs = [ phantomjs python nodePackages.eslint ];
@@ -22,6 +22,9 @@ in stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  doCheck = true;
+  checkTarget = "test";
+
   installPhase = ''
     mv $PWD $out
   '';
