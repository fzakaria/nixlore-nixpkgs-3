From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update OUnit to version 2.0.0
Date: Sun, 15 Feb 2015 04:03:56 +0000
Message-ID: <6349.patch.65152acbae53@nixpkgs.nixlore.dev>
In-Reply-To: <6349@nixpkgs.nixlore.dev>
References: <6349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6349/commits/65152acbae5343fc01652444f7726048d0b27763
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing URL looks like version 2.0.0, but actually
downloads the contents of ounit-1.2.0.tar.gz into a file named
ounit-2.0.0.tar.gz
---
 pkgs/development/ocaml-modules/ounit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ounit/default.nix b/pkgs/development/ocaml-modules/ounit/default.nix
index 5807ceb256b6..92b70a8cd1b7 100644
--- a/pkgs/development/ocaml-modules/ounit/default.nix
+++ b/pkgs/development/ocaml-modules/ounit/default.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation {
   name = "ounit-2.0.0";
 
   src = fetchurl {
-    url = http://forge.ocamlcore.org/frs/download.php/886/ounit-2.0.0.tar.gz;
-    sha256 = "1qw8k2czy0bxhsf25kfpgywhpqmg7bi57rmyhlnmbddmvc61pg76";
+    url = https://forge.ocamlcore.org/frs/download.php/1258/ounit-2.0.0.tar.gz;
+    sha256 = "118xsadrx84pif9vaq13hv4yh22w9kmr0ypvhrs0viir1jr0ajjd";
   };
 
   buildInputs = [ocaml findlib camlp4];
