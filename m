From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Use one line per arg
Date: Sat, 27 Jul 2019 20:22:20 +0000
Message-ID: <65480.patch.78228e9d7210@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/78228e9d72100d3051234d942b61cc18f3e5b595
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/syncthingtray/default.nix             | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 90a4af99ff9a..7940a1f74730 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -1,11 +1,21 @@
-{ mkDerivation, stdenv, lib, fetchFromGitHub
-, qtbase, extra-cmake-modules, cpp-utilities, qtutilities
-, cmake, kio, plasma-framework, qttools
+{ mkDerivation
+, stdenv
+, lib
+, fetchFromGitHub
+, qtbase
+, extra-cmake-modules
+, cpp-utilities
+, qtutilities
+, cmake
+, kio
+, plasma-framework
+, qttools
 , webviewProvider ? null
 , jsProvider ? null
 , enableKioPluginSupport ? false
 , enablePlasmoidSupport  ? false
-, systemdSupport ? true }:
+, systemdSupport ? true
+}:
 
 mkDerivation rec {
   version = "0.9.1";
