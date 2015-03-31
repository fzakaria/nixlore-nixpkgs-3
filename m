From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] electrum: remove redundant parameter
Date: Tue, 31 Mar 2015 20:34:12 +0000
Message-ID: <7110.patch.11dffa9164e4@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/11dffa9164e46b722fe1758ff61c86342ee21719
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 6175821da017..61686d84d78e 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, buildPythonPackage, pythonPackages, enableTrezor ? false }:
+{ stdenv, fetchurl, pythonPackages, enableTrezor ? false }:
 
-buildPythonPackage rec {
+pythonPackages.buildPythonPackage rec {
   namePrefix = "";
   name = "electrum-${version}";
   version = "2.5.1";
