From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] platformio-fhs: reorder inputs
Date: Tue, 09 Jan 2018 23:43:19 +0000
Message-ID: <33677.patch.24773d5c56f0@nixpkgs.nixlore.dev>
In-Reply-To: <33677@nixpkgs.nixlore.dev>
References: <33677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33677/commits/24773d5c56f0ff4a75782c2c89cadd025e4e6769
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/platformio/chrootenv.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
index a35fc0e9776c..0ac37bf873f7 100644
--- a/pkgs/development/arduino/platformio/chrootenv.nix
+++ b/pkgs/development/arduino/platformio/chrootenv.nix
@@ -1,4 +1,6 @@
-{ lib, buildFHSUserEnv, platformio, stdenv }:
+{ stdenv, lib, buildFHSUserEnv
+, platformio
+}:
 let
   pio-pkgs = pkgs: (with pkgs;
     [
