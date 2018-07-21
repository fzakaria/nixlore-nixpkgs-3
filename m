From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coursier: patch shebang to make it work in the nix sandboxes
Date: Sat, 21 Jul 2018 08:48:42 +0000
Message-ID: <43879.patch.dcd5d7af05eb@nixpkgs.nixlore.dev>
In-Reply-To: <43879@nixpkgs.nixlore.dev>
References: <43879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43879/commits/dcd5d7af05eb7db180270af3953ab4498029a24f
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before `/usr/bin/env sh` was in the script.
---
 pkgs/development/tools/coursier/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
index e3c8d7ed014d..7e660f3fcd90 100644
--- a/pkgs/development/tools/coursier/default.nix
+++ b/pkgs/development/tools/coursier/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
 
   buildCommand = ''
     install -Dm555 $src $out/bin/coursier
+    patchShebangs $out/bin/coursier
     wrapProgram $out/bin/coursier --prefix PATH ":" ${jre}/bin
   '';
 
