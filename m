From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webkitgtk: patch shebangs in postPatch
Date: Thu, 15 Mar 2018 01:21:23 +0000
Message-ID: <37050.patch.d8cbda19d5a3@nixpkgs.nixlore.dev>
In-Reply-To: <37050@nixpkgs.nixlore.dev>
References: <37050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37050/commits/d8cbda19d5a32c61cc703031e748b68a978bfbc7
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this eliminates a build error due to /bin/bash in build scripts
---
 pkgs/development/libraries/webkitgtk/2.20.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/2.20.nix b/pkgs/development/libraries/webkitgtk/2.20.nix
index 19a51727fc95..1e60aa32e18e 100644
--- a/pkgs/development/libraries/webkitgtk/2.20.nix
+++ b/pkgs/development/libraries/webkitgtk/2.20.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation rec {
     ## TODO add necessary patches for Darwin
   ];
 
+  postPatch = ''
+    patchShebangs .
+  '';
+
   cmakeFlags = [
   "-DPORT=GTK"
   "-DUSE_LIBHYPHEN=0"
