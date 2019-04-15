From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] purescript: consistent pkg name and attr name
Date: Mon, 15 Apr 2019 10:01:29 +0000
Message-ID: <59589.patch.ccf59c0ac2c2@nixpkgs.nixlore.dev>
In-Reply-To: <59589@nixpkgs.nixlore.dev>
References: <59589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59589/commits/ccf59c0ac2c2120ca85cb3da21327a5d5178e7ff
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ version must start with a number
---
 .../compilers/purescript/purescript/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
index 65755bdc01c9..67818bfa1dc9 100644
--- a/pkgs/development/compilers/purescript/purescript/default.nix
+++ b/pkgs/development/compilers/purescript/purescript/default.nix
@@ -17,19 +17,19 @@ let
         '';
 
 in stdenv.mkDerivation rec {
-  name = "purs-simple";
-  version = "v0.12.5";
+  pname = "purescript";
+  version = "0.12.5";
 
   src =
     if stdenv.isDarwin
     then
     fetchurl {
-      url = "https://github.com/purescript/purescript/releases/download/v0.12.5/macos.tar.gz";
+      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/macos.tar.gz";
       sha256 = "15j9lkrl15dicx37bmh0199b3qdixig7w24wvdzi20jqbacz8nkn";
     }
     else
     fetchurl {
-      url = "https://github.com/purescript/purescript/releases/download/v0.12.5/linux64.tar.gz";
+      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/linux64.tar.gz";
       sha256 = "07dva5gxq77g787krscv4dsz5088fzkvpmm9fwxw9a59jszzs7kq";
     };
 
