From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radare2: add propagated build inputs
Date: Tue, 08 Jan 2019 20:26:09 +0000
Message-ID: <53667.patch.5c65a76a19ec@nixpkgs.nixlore.dev>
In-Reply-To: <53667@nixpkgs.nixlore.dev>
References: <53667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53667/commits/5c65a76a19ec0b2cf562e49183730f3f43403006
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the cutter build which was broken when radare2 was moved away from
vendored dependencies in #51837.
---
 pkgs/development/tools/analysis/radare2/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 5b4bde0ff0af..eac1bc7b51ed 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -75,12 +75,19 @@ let
       depsBuildBuild = [ buildPackages.stdenv.cc ];
 
       nativeBuildInputs = [ pkgconfig ];
-      buildInputs = [ file libzip xxHash readline libusb libewf perl zlib openssl libuv ]
+      buildInputs = [ file readline libusb libewf perl zlib openssl libuv ]
         ++ optional useX11 [ gtkdialog vte gtk2 ]
         ++ optional rubyBindings [ ruby ]
         ++ optional pythonBindings [ python3 ]
         ++ optional luaBindings [ lua ];
 
+      propagatedBuildInputs = [
+        # radare2 exposes r_lib which depends on these libraries
+        file # for its list of magic numbers (`libmagic`)
+        libzip
+        xxHash
+      ];
+
       meta = {
         description = "unix-like reverse engineering framework and commandline tools";
         homepage = http://radare.org/;
