From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] electrum: TREZOR hardware wallet support
Date: Tue, 31 Mar 2015 20:34:11 +0000
Message-ID: <7110.patch.2488700a246b@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/2488700a246b2fe7bf82d676eb3cec0fb92797be
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 4ac4c93471e9..6175821da017 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchurl, buildPythonPackage, pythonPackages, slowaes }:
+{ stdenv, fetchurl, buildPythonPackage, pythonPackages, enableTrezor ? false }:
 
 buildPythonPackage rec {
+  namePrefix = "";
   name = "electrum-${version}";
   version = "2.5.1";
 
@@ -22,7 +23,7 @@ buildPythonPackage rec {
     requests
     slowaes
     tlslite
-  ];
+  ] ++ stdenv.lib.optional enableTrezor trezor;
 
   preInstall = ''
     mkdir -p $out/share
