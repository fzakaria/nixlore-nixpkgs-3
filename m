From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nox: Do not wrap
Date: Fri, 09 Jan 2015 18:38:08 +0000
Message-ID: <5673.patch.67d0e60f6c69@nixpkgs.nixlore.dev>
In-Reply-To: <5673@nixpkgs.nixlore.dev>
References: <5673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5673/commits/67d0e60f6c69f49b73eab5685b94a4c651e31978
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes madjar/nox#17.
---
 pkgs/tools/package-management/nox/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
index 1345cfe502f6..32af196c46e8 100644
--- a/pkgs/tools/package-management/nox/default.nix
+++ b/pkgs/tools/package-management/nox/default.nix
@@ -1,4 +1,4 @@
-{ lib, pythonPackages, fetchurl, makeWrapper, nix }:
+{ lib, pythonPackages, fetchurl }:
 
 pythonPackages.buildPythonPackage rec {
   name = "nox-${version}";
@@ -10,7 +10,7 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "1s1jhickdhym70qrb5h4qxq1mvkpwgdppqpfb2jnpfaf1az6c207";
   };
 
-  buildInputs = [ pythonPackages.pbr makeWrapper ];
+  buildInputs = [ pythonPackages.pbr ];
 
   pythonPath = with pythonPackages; [
       dogpile_cache
@@ -19,8 +19,6 @@ pythonPackages.buildPythonPackage rec {
       characteristic
     ];
 
-  postInstall = "wrapProgram $out/bin/nox --prefix PATH : ${nix}/bin";
-
   meta = {
     homepage = https://github.com/madjar/nox;
     description = "Tools to make nix nicer to use";
