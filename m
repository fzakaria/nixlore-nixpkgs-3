From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] webkitgtk: Add system name for mingw cross builds.
Date: Sun, 12 Apr 2015 06:45:16 +0000
Message-ID: <7334.patch.c6ce0f4a9696@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/c6ce0f4a9696479bbc8c79bfb033dd672ee03cea
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our stdenv currently only passes the cross compilation options/flags to
autotools and friends and doesn't include cmake. So until we have
implemented a generic hook for cmake, let's set it directly here until
we have the necessary patience to fix this for cmake directly.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/webkitgtk/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 8582e1edf4e0..ad13e967a231 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
 
   patches = [ ./finding-harfbuzz-icu.patch ];
 
-  cmakeFlags = [ "-DPORT=GTK" ];
+  cmakeFlags = [ "-DPORT=GTK" ]
+    ++ optionals (stdenv ? cross && stdenv.cross.libc == "msvcrt") [
+      "-DCMAKE_SYSTEM_NAME=Windows"
+    ];
 
   nativeBuildInputs = [
     cmake perl python ruby bison gperf sqlite
