From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makeLinuxHeaders: support kernel 5.3 and newer
Date: Mon, 06 Jan 2020 17:04:59 +0000
Message-ID: <77103.patch.54316cd1c991@nixpkgs.nixlore.dev>
In-Reply-To: <77103@nixpkgs.nixlore.dev>
References: <77103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77103/commits/54316cd1c991c270715aed94941f4bb790855302
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index fb2b90689214..59e5695babfd 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -1,5 +1,5 @@
 { stdenvNoCC, lib, buildPackages
-, fetchurl, perl
+, fetchurl, perl, rsync
 , elf-header
 }:
 
@@ -16,7 +16,9 @@ let
     # We do this so we have a build->build, not build->host, C compiler.
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     # `elf-header` is null when libc provides `elf.h`.
-    nativeBuildInputs = [ perl elf-header ];
+    nativeBuildInputs = [ perl elf-header ]
+      # rsync usage added in 5.3 (59b2bd05f5f4)
+      ++ lib.optionals (lib.versionAtLeast version "5.3") [ rsync ];
 
     extraIncludeDirs = lib.optional stdenvNoCC.hostPlatform.isPowerPC ["ppc"];
 
@@ -58,9 +60,10 @@ let
     + '' mkdir -p $out/include/config
       echo "${version}-default" > $out/include/config/kernel.release
     ''
-    # These oddly named file records the `SHELL` passed, which causes bootstrap
-    # tools run-time dependency.
-    + ''
+    # These oddly named file records the `SHELL` passed, which causes
+    # bootstrap tools run-time dependency. These files were removed in
+    # 5.3 (59b2bd05f5f4).
+    + lib.optionalString (lib.versionOlder version "5.3") ''
       find "$out" -name '..install.cmd' -print0 | xargs -0 rm
     '';
 
