From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] electrum: TREZOR hardware wallet support
Date: Mon, 30 Mar 2015 22:18:51 +0000
Message-ID: <7094.patch.7698d9c2ed68@nixpkgs.nixlore.dev>
In-Reply-To: <7094@nixpkgs.nixlore.dev>
References: <7094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7094/commits/7698d9c2ed68b84614bca693c842a4150b71de47
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 0f7b85e055b7..75a84698c32d 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchurl, buildPythonPackage, pythonPackages, slowaes }:
+{ stdenv, fetchurl, buildPythonPackage, pythonPackages, enableTrezor ? false }:
 
 buildPythonPackage rec {
+  namePrefix = "";
   name = "electrum-${version}";
   version = "2.0.4";
 
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     requests
     slowaes
     tlslite
-  ];
+  ] ++ stdenv.lib.optional enableTrezor trezor;
 
   preInstall = ''
     mkdir -p $out/share
