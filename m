From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geteltorito: switch to upstream dist
Date: Tue, 04 Oct 2016 15:34:45 +0000
Message-ID: <19226.patch.151fa9014428@nixpkgs.nixlore.dev>
In-Reply-To: <19226@nixpkgs.nixlore.dev>
References: <19226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19226/commits/151fa9014428d787e285a426fce1b258227e0b2e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has now a versioned release, so we switch over from the github
mirror.
---
 pkgs/tools/misc/geteltorito/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/geteltorito/default.nix b/pkgs/tools/misc/geteltorito/default.nix
index 9e936548050f..ec011aaa0079 100644
--- a/pkgs/tools/misc/geteltorito/default.nix
+++ b/pkgs/tools/misc/geteltorito/default.nix
@@ -1,14 +1,12 @@
-{ stdenv, perl, ronn, fetchFromGitHub }:
+{ stdenv, perl, ronn, fetchurl }:
 
 stdenv.mkDerivation rec {
   name = "geteltorito-${version}";
   version = "0.6";
 
-  src = fetchFromGitHub {
-      owner = "Profpatsch";
-      repo = "geteltorito";
-      rev = version;
-      sha256 = "05bcn3pam29xmsz1ykyqsdbkz8y23kcrvvhm987f65wd1g741f75";
+  src = fetchurl {
+    url = "https://userpages.uni-koblenz.de/~krienke/ftp/noarch/geteltorito/geteltorito-${version}.tar.gz";
+    sha256 = "1gkbm9ahj2mgqrkrfpibzclsriqgsbsvjh19fr815vpd9f6snkxv";
   };
 
   buildInputs = [ perl ronn ];
