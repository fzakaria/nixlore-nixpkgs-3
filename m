From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: fix darwin sandboxed build
Date: Mon, 18 Mar 2019 02:13:49 +0000
Message-ID: <57839.patch.dd92948189c1@nixpkgs.nixlore.dev>
In-Reply-To: <57839@nixpkgs.nixlore.dev>
References: <57839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57839/commits/dd92948189c1666a5a97403e56a463a3222cb78b
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09e36a7c247490f1f11f29c2bf80fce3cb11336d)
---
 pkgs/development/compilers/go/1.11.nix | 4 ++++
 pkgs/development/compilers/go/1.12.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
index db3731c2fcaa..b8e3f57a7efa 100644
--- a/pkgs/development/compilers/go/1.11.nix
+++ b/pkgs/development/compilers/go/1.11.nix
@@ -112,6 +112,8 @@ stdenv.mkDerivation rec {
     sed -i '/TestCredentialNoSetGroups/areturn' src/os/exec/exec_posix_test.go
     sed -i '/TestRead0/areturn' src/os/os_test.go
     sed -i '/TestSystemRoots/areturn' src/crypto/x509/root_darwin_test.go
+    sed -i '/TestBadLocationErrMsg/areturn' src/time/zoneinfo_test.go
+    sed -i '/TestTerminalSignal/areturn' src/os/signal/signal_cgo_test.go
 
     sed -i '/TestGoInstallRebuildsStalePackagesInOtherGOPATH/areturn' src/cmd/go/go_test.go
     sed -i '/TestBuildDashIInstallsDependencies/areturn' src/cmd/go/go_test.go
@@ -231,6 +233,8 @@ stdenv.mkDerivation rec {
 
   disallowedReferences = [ goBootstrap ];
 
+  __darwinAllowLocalNetworking = true;  # tests need localhost networking
+
   meta = with stdenv.lib; {
     branch = "1.11";
     homepage = http://golang.org/;
diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
index d7bbd4eaf0fc..355382dcce62 100644
--- a/pkgs/development/compilers/go/1.12.nix
+++ b/pkgs/development/compilers/go/1.12.nix
@@ -110,6 +110,8 @@ stdenv.mkDerivation rec {
     sed -i '/TestCredentialNoSetGroups/areturn' src/os/exec/exec_posix_test.go
     sed -i '/TestRead0/areturn' src/os/os_test.go
     sed -i '/TestSystemRoots/areturn' src/crypto/x509/root_darwin_test.go
+    sed -i '/TestBadLocationErrMsg/areturn' src/time/zoneinfo_test.go
+    sed -i '/TestTerminalSignal/areturn' src/os/signal/signal_cgo_test.go
 
     sed -i '/TestGoInstallRebuildsStalePackagesInOtherGOPATH/areturn' src/cmd/go/go_test.go
     sed -i '/TestBuildDashIInstallsDependencies/areturn' src/cmd/go/go_test.go
@@ -233,6 +235,8 @@ stdenv.mkDerivation rec {
 
   disallowedReferences = [ goBootstrap ];
 
+  __darwinAllowLocalNetworking = true;  # tests need localhost networking
+
   meta = with stdenv.lib; {
     branch = "1.12";
     homepage = http://golang.org/;
