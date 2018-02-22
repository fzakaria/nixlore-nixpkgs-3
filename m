From: "Tyler Compton" <xaviosx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] go: Make 1.10 the default & fix dependent packages
Date: Thu, 22 Feb 2018 04:09:43 +0000
Message-ID: <35311.patch.af9f5857050c@nixpkgs.nixlore.dev>
In-Reply-To: <35311@nixpkgs.nixlore.dev>
References: <35311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35311/commits/af9f5857050c61beed3441c9bcc551386fa0dca3
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like version 1.9.* of Kubernetes does not support Go 1.10 and a
stable release of 1.10 does not exist yet. Once it does, we can upgrade
and depend on Go 1.10.

cloudfoundry-cli seems to forcibly reference Go 1.9 even when upgraded,
I'm not sure why.
---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 6 +++---
 pkgs/development/tools/cloudfoundry-cli/default.nix         | 4 ++--
 pkgs/top-level/all-packages.nix                             | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index e2f431e2a5e5..f751f8398546 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, removeReferencesTo, which, go, go-bindata, makeWrapper, rsync
+{ stdenv, lib, fetchFromGitHub, removeReferencesTo, which, go_1_9, go-bindata, makeWrapper, rsync
 , iptables, coreutils
 , components ? [
     "cmd/kubeadm"
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     sha256 = "1dmq2g138h7fsswmq4l47b44gsl9anmm3ywqyi7y48f1rkvc11mk";
   };
 
-  buildInputs = [ removeReferencesTo makeWrapper which go rsync go-bindata ];
+  buildInputs = [ removeReferencesTo makeWrapper which go_1_9 rsync go-bindata ];
 
   outputs = ["out" "man" "pause"];
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    find $out/bin $pause/bin -type f -exec remove-references-to -t ${go} '{}' +
+    find $out/bin $pause/bin -type f -exec remove-references-to -t ${go_1_9} '{}' +
   '';
 
   meta = {
diff --git a/pkgs/development/tools/cloudfoundry-cli/default.nix b/pkgs/development/tools/cloudfoundry-cli/default.nix
index fc085b3e5ea5..13719290ae0a 100644
--- a/pkgs/development/tools/cloudfoundry-cli/default.nix
+++ b/pkgs/development/tools/cloudfoundry-cli/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, go }:
+{ stdenv, buildGoPackage, fetchFromGitHub, go_1_9 }:
 
 buildGoPackage rec {
   name = "cloudfoundry-cli-${version}";
@@ -23,7 +23,7 @@ buildGoPackage rec {
 
   installPhase = ''
     install -Dm555 go/bin/cli "$out/bin/cf"
-    remove-references-to -t ${go} "$out/bin/cf"
+    remove-references-to -t ${go_1_9} "$out/bin/cf"
     install -Dm444 -t "$out/share/bash-completion/completions/" "$src/ci/installers/completion/cf"
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d5a4758a36..db30f69d3809 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6222,7 +6222,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security Foundation;
   };
 
-  go = go_1_9;
+  go = go_1_10;
 
   go-repo-root = callPackage ../development/tools/go-repo-root { };
 
