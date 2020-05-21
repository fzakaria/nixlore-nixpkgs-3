From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.index: enable tests
Date: Thu, 21 May 2020 01:43:26 +0000
Message-ID: <88475.patch.3b23c72d220f@nixpkgs.nixlore.dev>
In-Reply-To: <88475@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475/commits/3b23c72d220f1db4c771c041c82ff8be1d86187a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/index/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/index/default.nix b/pkgs/development/ocaml-modules/index/default.nix
index f4b1844d684c..e43ec4821c37 100644
--- a/pkgs/development/ocaml-modules/index/default.nix
+++ b/pkgs/development/ocaml-modules/index/default.nix
@@ -1,4 +1,5 @@
-{ lib, fetchurl, buildDunePackage, fmt, logs, mtime, stdlib-shims }:
+{ lib, fetchurl, buildDunePackage, fmt, logs, mtime, stdlib-shims
+, alcotest, crowbar, re }:
 
 buildDunePackage rec {
   pname = "index";
@@ -14,6 +15,9 @@ buildDunePackage rec {
   buildInputs = [ stdlib-shims ];
   propagatedBuildInputs = [ fmt logs mtime ];
 
+  doCheck = true;
+  checkInputs = [ crowbar alcotest re ];
+
   meta = {
     homepage = "https://github.com/mirage/index";
     description = "A platform-agnostic multi-level index";
