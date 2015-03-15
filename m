From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic: Refactor and fix SHA
Date: Sun, 15 Mar 2015 18:21:35 +0000
Message-ID: <6820.patch.88f06ae2db76@nixpkgs.nixlore.dev>
In-Reply-To: <6820@nixpkgs.nixlore.dev>
References: <6820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6820/commits/88f06ae2db76d0452827dde3a3edbdbf11c6ce83
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's move from fetchzip to fetchFromGitHub. This was done as a result
of receiving the wrong SHA.
---
 pkgs/tools/backup/attic/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/backup/attic/default.nix b/pkgs/tools/backup/attic/default.nix
index 40882f04d161..2a523cbe767d 100644
--- a/pkgs/tools/backup/attic/default.nix
+++ b/pkgs/tools/backup/attic/default.nix
@@ -1,12 +1,14 @@
-{ stdenv, fetchzip, python3Packages, openssl, acl }:
+{ stdenv, fetchFromGitHub, python3Packages, openssl, acl }:
 
 python3Packages.buildPythonPackage rec {
-  name = "attic-0.14";
-  namePrefix = "";
+  version = "0.14";
+  name = "attic-${version}";
 
-  src = fetchzip {
-    url = "https://github.com/jborg/attic/archive/0.14.tar.gz";
-    sha256 = "17y7kihykaf84sy9cm00fn4wcc7rnhv2792kcwplylz7dsm7ksiw";
+  src = fetchFromGitHub {
+    owner = "jborg";
+    repo = "attic";
+    rev = version;
+    sha256 = "1ij99dmd571rvk3kz97vs7wbjj2pbbd54l310lydnwywxhqs8hrv";
   };
 
   propagatedBuildInputs = with python3Packages;
