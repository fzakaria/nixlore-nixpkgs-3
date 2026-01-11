From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] openbsd.librpcsvc: fix XDR generation and header installation
Date: Sun, 11 Jan 2026 05:18:11 +0000
Message-ID: <478929.patch.fcfe5c357d00@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/fcfe5c357d008c8d2ea2310db5a66443dac39885
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
index 77783a041894..d7f759523972 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   mkDerivation,
   bsdSetupHook,
   openbsdSetupHook,
@@ -32,7 +33,14 @@ mkDerivation {
     statHook
   ];
 
-  makeFlags = [ "INCSDIR=$(dev)/include/rpcsvc" ];
+  # NetBSD rpcgen's inline code uses IXDR macros missing from OpenBSD.
+  postPatch = ''
+    substituteInPlace lib/librpcsvc/Makefile \
+      --replace-fail "rpcgen -C -c" "rpcgen -C -i 0 -c"
+  '';
+
+  # Without a working preprocessor, rpcgen silently generates empty stubs.
+  makeFlags = [ "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp" ];
 
   meta.platforms = lib.platforms.openbsd;
 }
