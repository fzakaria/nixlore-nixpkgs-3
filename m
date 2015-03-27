From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kona: bump to 3.21
Date: Fri, 27 Mar 2015 18:36:25 +0000
Message-ID: <7035.patch.933e6cc83244@nixpkgs.nixlore.dev>
In-Reply-To: <7035@nixpkgs.nixlore.dev>
References: <7035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7035/commits/933e6cc83244c974403e2bdbee63271a3c9db537
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use release tarball rather than GIT checkout. Note: disregard the
platform and arch embedded in the release tarball name.
---
 pkgs/development/interpreters/kona/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/kona/default.nix b/pkgs/development/interpreters/kona/default.nix
index ab89332046aa..03c836d9251a 100644
--- a/pkgs/development/interpreters/kona/default.nix
+++ b/pkgs/development/interpreters/kona/default.nix
@@ -1,13 +1,12 @@
-{ stdenv, fetchgit }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   name = "kona-${version}";
-  src = fetchgit {
-    url = "https://github.com/kevinlawler/kona.git";
-    rev = "81e95b395144f4b02fe8782ad87c1f218b511c43";
-    sha256 = "1jzxz5pg6p1y6nq3wyjyzxh0j72pzjrkm0mn1rs2mrm3zja9q658";
+  version = "3.21";
+  src = fetchurl {
+    url = "https://github.com/kevinlawler/kona/archive/Win.${version}-64.tar.gz";
+    sha256 = "0c1yf3idqkfq593xgqb25r2ykmfmp83zzh3q7kb8095a069gvri3";
   };
-  version = "git-${src.rev}";
 
   makeFlags = "PREFIX=$(out)";
   preInstall = ''mkdir -p "$out/bin"'';
