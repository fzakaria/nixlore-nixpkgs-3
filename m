From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] taskserver: Fix awk in taskdctl
Date: Sat, 09 May 2015 06:16:50 +0000
Message-ID: <7771.patch.17e54917ce64@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771/commits/17e54917ce64b5a3f0a691e2edafcd38d2dcb403
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/taskserver/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/misc/taskserver/default.nix b/pkgs/servers/misc/taskserver/default.nix
index 3d34bb8e11f2..0b36eea61023 100644
--- a/pkgs/servers/misc/taskserver/default.nix
+++ b/pkgs/servers/misc/taskserver/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, libuuid, gnutls }:
+{ stdenv, fetchurl, cmake, libuuid, gnutls, gawk }:
 
 stdenv.mkDerivation rec {
   name = "taskserver-${version}";
@@ -11,7 +11,12 @@ stdenv.mkDerivation rec {
     sha256 = "1d110q9vw8g5syzihxymik7hd27z1592wkpz55kya6lphzk8i13v";
   };
 
-  nativeBuildInputs = [ cmake libuuid gnutls ];
+  nativeBuildInputs = [ cmake libuuid gnutls gawk ];
+
+  preFixup = ''
+    substituteInPlace $out/bin/taskdctl \
+      --replace "awk" "${gawk}/bin/awk"
+  '';
 
   meta = {
     description = "Server for synchronising Taskwarrior clients";
