From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ghidra-extensions.kaiju: include libz3
Date: Sun, 27 Dec 2026 15:53:10 +0000
Message-ID: <608110.patch.0ea904e4b2d0@nixpkgs.nixlore.dev>
In-Reply-To: <608110@nixpkgs.nixlore.dev>
References: <608110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608110/commits/0ea904e4b2d0e4a83d5421d50e6078a51a89961f
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
index 75bb25f6e5e2..358d8688f2e3 100644
--- a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
@@ -43,8 +43,14 @@ let
     preBuild = ''
       mkdir -p build/cmake/z3/java-bindings
       ln -s ${lib.getOutput "java" z3_lib}/share/java/com.microsoft.z3.jar build/cmake/z3/java-bindings
-      mkdir -p os/${ghidraPlatformName}
-      cp ${lib.getOutput "java" z3_lib}/lib/* os/${ghidraPlatformName}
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
