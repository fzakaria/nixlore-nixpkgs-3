From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra-extensions.kaiju: include libz3
Date: Sun, 27 Dec 2026 15:53:08 +0000
Message-ID: <608109.patch.36dd4226f7a5@nixpkgs.nixlore.dev>
In-Reply-To: <608109@nixpkgs.nixlore.dev>
References: <608109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608109/commits/36dd4226f7a5962a5bebbd2e94b1ac5cb57b1f0b
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
index 75bb25f6e5e2..f839d89c3c1a 100644
--- a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
@@ -45,6 +45,7 @@ let
       ln -s ${lib.getOutput "java" z3_lib}/share/java/com.microsoft.z3.jar build/cmake/z3/java-bindings
       mkdir -p os/${ghidraPlatformName}
       cp ${lib.getOutput "java" z3_lib}/lib/* os/${ghidraPlatformName}
+      cp ${lib.getLib z3_lib}/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} os/${ghidraPlatformName}
     '';
 
     gradleFlags = [ "-PKAIJU_SKIP_Z3_BUILD=true" ];
