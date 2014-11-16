From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rr: Bump to version 2.0.0 and fetch it from github.
Date: Sun, 16 Nov 2014 17:14:36 +0000
Message-ID: <5008.patch.8caa0ea52530@nixpkgs.nixlore.dev>
In-Reply-To: <5008@nixpkgs.nixlore.dev>
References: <5008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5008/commits/8caa0ea5253006f5ae66d531c13e3981ceddce90
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rr/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
index 797fce755cc6..c2ab7a334fe8 100644
--- a/pkgs/development/tools/analysis/rr/default.nix
+++ b/pkgs/development/tools/analysis/rr/default.nix
@@ -1,15 +1,17 @@
-{ stdenv, fetchurl, unzip, cmake, libpfm }:
+{ stdenv, fetchFromGitHub, cmake, libpfm, zlib }:
 
 stdenv.mkDerivation rec {
-  version = "1.3.0";
+  version = "2.0.0";
   name = "rr-${version}";
 
-  src = fetchurl {
-    url = "https://github.com/mozilla/rr/archive/${version}.zip";
-    sha256 = "c7b7efac77f00805a26b0530e0bca4076b4b058374e5501328ec17cf0fa27021";
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "rr";
+    rev = version;
+    sha256 = "0mlxkj35zmm15dgnc7rfynnh2s2hpym01147vwc8pwv8qgab903s";
   };
 
-  buildInputs = [ unzip cmake libpfm ];
+  buildInputs = [ cmake libpfm zlib ];
   cmakeFlags = "-DCMAKE_C_FLAGS_RELEASE:STRING= -DCMAKE_CXX_FLAGS_RELEASE:STRING=";
 
   meta = {
