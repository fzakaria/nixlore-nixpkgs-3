From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! generate configuration from package metadata
Date: Tue, 21 Nov 2017 20:53:29 +0000
Message-ID: <31910.patch.96e458022cb4@nixpkgs.nixlore.dev>
In-Reply-To: <31910@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910/commits/96e458022cb4670aedc71663b33f45c61da4868f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/zeronet/default.nix            | 24 +------------------
 1 file changed, 1 insertion(+), 23 deletions(-)

diff --git a/pkgs/applications/networking/zeronet/default.nix b/pkgs/applications/networking/zeronet/default.nix
index ea7d09b77626..c98a692952b6 100644
--- a/pkgs/applications/networking/zeronet/default.nix
+++ b/pkgs/applications/networking/zeronet/default.nix
@@ -1,26 +1,5 @@
-{ stdenv, fetchFromGitHub, pythonPackages
-, zeronetDatadir ? "/var/lib/zeronet"
-, zeronetLogdir ? "/var/log/zeronet"
-, zeronetUIIP ? null
-, zeronetUIPassword ? null
-}:
+{ stdenv, fetchFromGitHub, pythonPackages }:
 
-let
-  config = builtins.toFile "zeronet.conf" ''
-    [global]
-    data_dir = ${zeronetDatadir}
-    log_dir = ${zeronetLogdir}
-  ''
-  + (if !isNull zeronetUIIP then
-      ''
-      ui_ip = ${zeronetUIIP}
-      '' else "")
-  + (if !isNull zeronetUIPassword then
-      ''
-      ui_password = ${zeronetUIPassword}
-      '' else "")
-  ;
-in
 pythonPackages.buildPythonApplication rec {
   version = "0.6.0";
   name = "zeronet-${version}";
@@ -39,7 +18,6 @@ pythonPackages.buildPythonApplication rec {
   installPhase = ''
     mkdir $out/bin -p
     cp ./* -r $out/bin
-    ln -s ${config} $out/bin/zeronet.conf
   '';
 
   meta = {
