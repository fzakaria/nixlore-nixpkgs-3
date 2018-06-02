From: "Francesco Gazzetta" <francygazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulletml: fix build failure due to -Wformat-security
Date: Sat, 02 Jun 2018 08:07:09 +0000
Message-ID: <41387.patch.ab2c15ed5c27@nixpkgs.nixlore.dev>
In-Reply-To: <41387@nixpkgs.nixlore.dev>
References: <41387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41387/commits/ab2c15ed5c272dcefa7e74b84df079de60823d1d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some files are built with -Wno-format, which is not compatible with the
default hardening setting of -Wformat-security in Nixpkgs.
---
 pkgs/development/libraries/bulletml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/bulletml/default.nix b/pkgs/development/libraries/bulletml/default.nix
index 240cc057a821..b61ac1dcb09f 100644
--- a/pkgs/development/libraries/bulletml/default.nix
+++ b/pkgs/development/libraries/bulletml/default.nix
@@ -38,6 +38,7 @@ in stdenv.mkDerivation {
     "-C src"
   ];
   nativeBuildInputs = [ bison perl ];
+  hardeningDisable = [ "format" ];
 
   installPhase = ''
     install -D -m 644 src/bulletml.d "$out"/include/d/bulletml.d
