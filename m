From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tpacpi-bat: use version & fetchFromGitHub
Date: Sun, 06 Nov 2016 12:18:04 +0000
Message-ID: <20213.patch.f8b1b2f7a646@nixpkgs.nixlore.dev>
In-Reply-To: <20213@nixpkgs.nixlore.dev>
References: <20213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20213/commits/f8b1b2f7a646b0e607e17f722f2a78e296fc3f4c
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tpacpi-bat/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tpacpi-bat/default.nix b/pkgs/os-specific/linux/tpacpi-bat/default.nix
index fa633091453b..bf60331d8ade 100644
--- a/pkgs/os-specific/linux/tpacpi-bat/default.nix
+++ b/pkgs/os-specific/linux/tpacpi-bat/default.nix
@@ -1,12 +1,14 @@
-{ stdenv, fetchgit, perl, kmod }:
+{ stdenv, fetchFromGitHub, perl, kmod }:
 
 # Requires the acpi_call kernel module in order to run.
 stdenv.mkDerivation rec {
-  name = "tpacpi-bat";
+  name = "tpacpi-bat-${version}";
+  version = "3.0";
 
-  src = fetchgit {
-    url = "https://github.com/teleshoes/tpacpi-bat.git";
-    rev = "06ec1d5c7e0766b43b5acb98dd61aa96360da6be";
+  src = fetchFromGitHub {
+    owner = "teleshoes";
+    repo = "tpacpi-bat";
+    rev = "v${version}";
     sha256 = "0l72qvjk5j7sg9x4by7an0xwx65x10dx82fky8lnwlwfv54vgg8l";
   };
 
