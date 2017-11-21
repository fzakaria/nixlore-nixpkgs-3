From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] generate configuration from package metadata
Date: Tue, 21 Nov 2017 20:53:27 +0000
Message-ID: <31910.patch.7df62e0c21fb@nixpkgs.nixlore.dev>
In-Reply-To: <31910@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910/commits/7df62e0c21fb8ee9bec2f5ad9966b9d14ff8ee13
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/zeronet/default.nix            | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/zeronet/default.nix b/pkgs/applications/networking/zeronet/default.nix
index 54b1db7831a8..ea7d09b77626 100644
--- a/pkgs/applications/networking/zeronet/default.nix
+++ b/pkgs/applications/networking/zeronet/default.nix
@@ -1,5 +1,26 @@
-{ stdenv, fetchFromGitHub, pythonPackages, musl }:
+{ stdenv, fetchFromGitHub, pythonPackages
+, zeronetDatadir ? "/var/lib/zeronet"
+, zeronetLogdir ? "/var/log/zeronet"
+, zeronetUIIP ? null
+, zeronetUIPassword ? null
+}:
 
+let
+  config = builtins.toFile "zeronet.conf" ''
+    [global]
+    data_dir = ${zeronetDatadir}
+    log_dir = ${zeronetLogdir}
+  ''
+  + (if !isNull zeronetUIIP then
+      ''
+      ui_ip = ${zeronetUIIP}
+      '' else "")
+  + (if !isNull zeronetUIPassword then
+      ''
+      ui_password = ${zeronetUIPassword}
+      '' else "")
+  ;
+in
 pythonPackages.buildPythonApplication rec {
   version = "0.6.0";
   name = "zeronet-${version}";
@@ -11,13 +32,14 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "0qzfm4k63rfxqz72c70d67yrp8jdndsfm891k0drd0prr0fm2fhw";
   };
 
-  buildInputs = with pythonPackages; [ gevent msgpack ];
+  propagatedBuildInputs = with pythonPackages; [ gevent msgpack ];
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 
   installPhase = ''
     mkdir $out/bin -p
     cp ./* -r $out/bin
+    ln -s ${config} $out/bin/zeronet.conf
   '';
 
   meta = {
