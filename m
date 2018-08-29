From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/mesos: fix test
Date: Wed, 29 Aug 2018 16:52:53 +0000
Message-ID: <45758.patch.3797dba378ca@nixpkgs.nixlore.dev>
In-Reply-To: <45758@nixpkgs.nixlore.dev>
References: <45758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45758/commits/3797dba378ca83d3a3c4a6d50882f6663d478fcf
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fallout from 39e678e24e38f1f374eaf5463b424ebdf75df9af :
dockerTools.buildImage no longer applies default tag "latest"
---
 nixos/tests/mesos.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/mesos.nix b/nixos/tests/mesos.nix
index 3ceb1d8125b2..2e6dc0eda063 100644
--- a/nixos/tests/mesos.nix
+++ b/nixos/tests/mesos.nix
@@ -33,6 +33,7 @@ import ./make-test.nix ({ pkgs, ...} : rec {
 
   simpleDocker = pkgs.dockerTools.buildImage {
     name = "echo";
+    tag = "latest";
     contents = [ pkgs.stdenv.shellPackage pkgs.coreutils ];
     config = {
       Env = [
