From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] electrum: remove redundant parameter
Date: Mon, 30 Mar 2015 22:18:52 +0000
Message-ID: <7094.patch.e40cabf2197b@nixpkgs.nixlore.dev>
In-Reply-To: <7094@nixpkgs.nixlore.dev>
References: <7094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7094/commits/e40cabf2197b99ae015b3d7a10c0f8869e6d6638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 75a84698c32d..fb438355c242 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, buildPythonPackage, pythonPackages, enableTrezor ? false }:
+{ stdenv, fetchurl, pythonPackages, enableTrezor ? false }:
 
-buildPythonPackage rec {
+pythonPackages.buildPythonPackage rec {
   namePrefix = "";
   name = "electrum-${version}";
   version = "2.0.4";
