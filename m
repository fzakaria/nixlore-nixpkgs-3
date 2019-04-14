From: "Alexandre Pereira" <pereira.alex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix wrong -DLIBDIR
Date: Sun, 14 Apr 2019 21:56:02 +0000
Message-ID: <59524.patch.d049ed29856f@nixpkgs.nixlore.dev>
In-Reply-To: <59524@nixpkgs.nixlore.dev>
References: <59524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59524/commits/d049ed29856f315560eb9c2e7b1e1baa9238b813
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix wrong -DLIBDIR to include nix store path, and find the missing libs. without this, roccateventhandler doesn't detect devices properly ( and doesn't create device dbus methods ).
also replace \${out} on -DUDEVDIR with proper ${placeholder "out"}

tested these changes locally and fixed roccat-tools that weren't working with my roccat keyboard and mouse.
---
 pkgs/os-specific/linux/roccat-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/roccat-tools/default.nix b/pkgs/os-specific/linux/roccat-tools/default.nix
index d5bbe91979ff..1f97665451c9 100644
--- a/pkgs/os-specific/linux/roccat-tools/default.nix
+++ b/pkgs/os-specific/linux/roccat-tools/default.nix
@@ -26,10 +26,10 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   cmakeFlags = [
-    "-DUDEVDIR=\${out}/lib/udev/rules.d"
+    "-DUDEVDIR=${placeholder "out"}/lib/udev/rules.d"
     "-DCMAKE_MODULE_PATH=${libgaminggear.dev}/lib/cmake"
     "-DWITH_LUA=${lua.luaversion}"
-    "-DLIBDIR=lib"
+    "-DLIBDIR=${placeholder "out"}/lib"
   ];
 
   meta = {
