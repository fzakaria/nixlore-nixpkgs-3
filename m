From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Point coreclr to 2.0.0 release
Date: Fri, 06 Oct 2017 10:10:22 +0000
Message-ID: <30156.patch.9356779fb325@nixpkgs.nixlore.dev>
In-Reply-To: <30156@nixpkgs.nixlore.dev>
References: <30156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30156/commits/9356779fb325cfbf54433d0b29de8da2e4b019b7
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/coreclr/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
index b619bf6ce208..6d4e611a37e8 100644
--- a/pkgs/development/compilers/coreclr/default.nix
+++ b/pkgs/development/compilers/coreclr/default.nix
@@ -12,19 +12,20 @@
 , lttng-ust
 , liburcu
 , libuuid
+, libkrb5
 , ed
 , debug ? false
 }:
 
 stdenv.mkDerivation rec {
   name = "coreclr-${version}";
-  version = "1.0.4";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner  = "dotnet";
     repo   = "coreclr";
     rev    = "v${version}";
-    sha256 = "1wpig71q0kh2yrq162d32x00zlwrrs1wymkgijh49cqkn4cwkh91";
+    sha256 = "16z58ix8kmk8csfy5qsqz8z30czhrap2vb8s8vdflmbcfnq31jcw";
   };
 
   buildInputs = [
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     lttng-ust
     liburcu
     libuuid
+    libkrb5
     ed
   ];
 
@@ -73,7 +75,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
+    # set -x
     ./build.sh $BuildArch $BuildType
+    # set +x
 
     # Try to make some sensible hierarchy out of the output
     pushd bin/Product/Linux.$BuildArch.$BuildType
