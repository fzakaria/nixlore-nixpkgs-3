From: "Daniel Beecham" <daniel@lunix.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update libwebsockets from 2.3.0 to 2.4.1
Date: Mon, 01 Jan 2018 20:47:45 +0000
Message-ID: <33295.patch.141edacc9982@nixpkgs.nixlore.dev>
In-Reply-To: <33295@nixpkgs.nixlore.dev>
References: <33295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33295/commits/141edacc9982a4b6ed3443c231fcb5c020732312
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebsockets/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index 98f3ea1679cb..1ccbbec14eac 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -1,17 +1,17 @@
-{ fetchFromGitHub, stdenv, cmake, openssl, zlib, libuv }:
+{ fetchFromGitHub, stdenv, cmake, openssl, zlib, libuv, libev }:
 
 stdenv.mkDerivation rec {
   name = "libwebsockets-${version}";
-  version = "2.3.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "warmcat";
     repo = "libwebsockets";
     rev = "v${version}";
-    sha256 = "1hv2b5r6sg42xnqhm4ysjvyiz3cqpfmwaqm33vpbx0k7arj4ixvy";
+    sha256 = "0d3xqdq3hpk5l9cg4dqkba6jm6620y6knqqywya703662spmj2xw";
   };
 
-  buildInputs = [ cmake openssl zlib libuv ];
+  buildInputs = [ cmake openssl zlib libuv libev ];
   cmakeFlags = [ "-DLWS_WITH_PLUGINS=ON" ];
 
   meta = {
