From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] awscli: 1.7.41 -> 1.7.44
Date: Tue, 18 Aug 2015 09:30:01 +0000
Message-ID: <9321.patch.12bf3b3528bc@nixpkgs.nixlore.dev>
In-Reply-To: <9321@nixpkgs.nixlore.dev>
References: <9321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9321/commits/12bf3b3528bcad40ef24cc03c62f518037de287c
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People in #nixos told me to switch from fetchzip to fetchFromGitHub;
let me know if that's a bad change.
---
 pkgs/tools/admin/awscli/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index f544b81e78d5..4599e442e9b2 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -1,13 +1,15 @@
-{ stdenv, fetchzip, pythonPackages, groff }:
+{ stdenv, fetchFromGitHub, pythonPackages, groff }:
 
 pythonPackages.buildPythonPackage rec {
   name = "awscli-${version}";
-  version = "1.7.41";
+  version = "1.7.44";
   namePrefix = "";
 
-  src = fetchzip {
-    url = "https://github.com/aws/aws-cli/archive/${version}.tar.gz";
-    sha256 = "1xfvpqyxi5qaqcvm56q616k9zjidbc9l2vk1v3ld6lnlzri3a1ra";
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-cli";
+    rev = "42389bdca10b2bd708585d46a2a8a4e51b5f7ce7";
+    sha256 = "0p7s7kqpiki02m2vzwjsnkzms5smwsa6ipgnjab8sb6ihfd7ib3n";
   };
 
   propagatedBuildInputs = [
