From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghidra-extensions.kaiju: symlink z3 libraries
Date: Sun, 27 Dec 2026 16:09:39 +0000
Message-ID: <608117.patch.b6d704db3d5b@nixpkgs.nixlore.dev>
In-Reply-To: <608117@nixpkgs.nixlore.dev>
References: <608117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608117/commits/b6d704db3d5b32e5b67aa4e9d9ca8614a983fd6e
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
index f839d89c3c1a..358d8688f2e3 100644
--- a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
@@ -43,9 +43,14 @@ let
     preBuild = ''
       mkdir -p build/cmake/z3/java-bindings
       ln -s ${lib.getOutput "java" z3_lib}/share/java/com.microsoft.z3.jar build/cmake/z3/java-bindings
-      mkdir -p os/${ghidraPlatformName}
-      cp ${lib.getOutput "java" z3_lib}/lib/* os/${ghidraPlatformName}
-      cp ${lib.getLib z3_lib}/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} os/${ghidraPlatformName}
+    '';
+
+    # Linked after installation, since packing the extension would copy the libraries
+    postInstall = ''
+      osDir=$out/lib/ghidra/Ghidra/Extensions/kaiju/os/${ghidraPlatformName}
+      mkdir -p "$osDir"
+      ln -s ${lib.getOutput "java" z3_lib}/lib/* "$osDir"
+      ln -s ${lib.getLib z3_lib}/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} "$osDir"
     '';
 
     gradleFlags = [ "-PKAIJU_SKIP_Z3_BUILD=true" ];
