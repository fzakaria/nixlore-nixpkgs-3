From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vagrant: nitpick
Date: Wed, 07 Jun 2017 06:03:37 +0000
Message-ID: <26440.patch.fad2174b0dbc@nixpkgs.nixlore.dev>
In-Reply-To: <26440@nixpkgs.nixlore.dev>
References: <26440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26440/commits/fad2174b0dbca00e1b03cefa105fee5c03d8829f
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index b7f993c5b04f..8d86c96e4bfe 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -97,8 +97,8 @@ in stdenv.mkDerivation rec {
 
     # ruby libs
     rm -rf opt/vagrant/embedded/lib/*
-    for lib in $(ls ${ruby}/lib); do
-      ln -s ${ruby}/lib/$lib opt/vagrant/embedded/lib/$lib
+    for lib in ${ruby}/lib/*; do
+      ln -s $lib opt/vagrant/embedded/lib/''${lib##*/}
     done
 
     # libiconv: iconv
