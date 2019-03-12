From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Better versioning
Date: Tue, 12 Mar 2019 00:31:53 +0000
Message-ID: <57474.patch.2818b8c2cc2f@nixpkgs.nixlore.dev>
In-Reply-To: <57474@nixpkgs.nixlore.dev>
References: <57474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57474/commits/2818b8c2cc2f1df066cddbd6f475bc8e21969cdd
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/hopper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index e628741ad76f..bf4096c42a51 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchurl, pkgs, makeWrapper }:
+{ stdenv, fetchurl, pkgs, makeWrapper, lib }:
 
 stdenv.mkDerivation rec {
   pname    = "hopper";
   version = "4.5.7";
-  rev = "v{lib.versions.major version}";
+  rev = "v${lib.versions.major version}";
 
   src = fetchurl {
     url = "https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-${rev}-${version}-Linux.pkg.tar.xz";
