From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cctools, libtapi: bump
Date: Thu, 09 May 2019 02:46:18 +0000
Message-ID: <61172.patch.c339e46be0d7@nixpkgs.nixlore.dev>
In-Reply-To: <61172@nixpkgs.nixlore.dev>
References: <61172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61172/commits/c339e46be0d7cc58858fd14fb2567195fb402eaa
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/cctools/port.nix    | 4 ++--
 pkgs/os-specific/darwin/libtapi/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index 4927fae8de59..7dbfea2fcab3 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -24,8 +24,8 @@ let
     src = fetchFromGitHub {
       owner  = "tpoechtrager";
       repo   = "cctools-port";
-      rev    = "0dab7227acfd43f9b2a8209aedb668945073dd2d";
-      sha256 = "101v8vs4a5qyhvs1lvz33lxqmlb4b0bnian7w2g7jd34zvj14z0j";
+      rev    = "20af0932d47de9ee38ba421a532eb666787a16b2";
+      sha256 = "0zy4hx1bysqlh4628h8lvlvsr85wzq1cq7slhd5na2zbx89bzq8f";
     };
 
     outputs = [ "out" "dev" ];
diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
index d7ffb3c37e22..12553145e9d9 100644
--- a/pkgs/os-specific/darwin/libtapi/default.nix
+++ b/pkgs/os-specific/darwin/libtapi/default.nix
@@ -5,14 +5,14 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "tpoechtrager";
     repo = "apple-libtapi";
-    rev = "cc6f49238569aa8991373195c889364f5dcd5617";
-    sha256 = "00n9sr0khp2dsmsg7mfssq12b9cvdi03arzkpadvkaldy5vixb5s";
+    rev = "3efb201881e7a76a21e0554906cf306432539cef";
+    sha256 = "1vzm2sbszmxssbsik6363gs8r0il2kvp6faw97r52w4gyrlw14zf";
   };
 
   nativeBuildInputs = [ cmake python ];
 
   preConfigure = ''
-    cd src/apple-llvm/src
+    cd src/llvm
   '';
 
   cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=OFF" ];
