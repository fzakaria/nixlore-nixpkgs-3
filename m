From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] nixos/wrappers: refuse to build non-static `security-wrapper`s
Date: Thu, 31 Dec 2026 11:25:54 +0000
Message-ID: <609787.patch.b1ffc46e0907@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/b1ffc46e0907def3522329beb2906cf6d87bf70d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112554.VEgFq4gzQTXP5FLdiFEaqJuw-ILTQ2S1BQR-PPGSFdU@z>

---
 nixos/modules/security/wrappers/wrapper.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 0b54579dc634..ae949ba859f7 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -8,6 +8,9 @@
 }:
 # For testing:
 # $ nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./wrapper.nix { sourceProg = "${pkgs.hello}/bin/hello"; debug = true; }'
+let
+  readelf = lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}readelf";
+in
 stdenv.mkDerivation {
   name = "security-wrapper-${baseNameOf sourceProg}";
   buildInputs = [ linuxHeaders ];
@@ -39,5 +42,21 @@ stdenv.mkDerivation {
     + ''
       mkdir -p $out/bin
       $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
+    ''
+    # PAM, sudo and friends execve these wrappers by path, so a wrapper with a
+    # PT_INTERP that does not exist on NixOS fails with ENOENT and takes all
+    # password authentication down with it. That is silent at build time, so
+    # check for it rather than shipping a broken setuid binary.
+    #
+    # This has to live in installPhase and not in installCheckPhase, because
+    # stdenv drops the check phases whenever the build platform cannot execute
+    # the host platform - which is exactly the cross compilation case that
+    # regressed. readelf runs on the build platform, so it works either way.
+    + lib.optionalString stdenv.hostPlatform.isStatic ''
+      if ${readelf} -l $out/bin/security-wrapper | grep -q INTERP; then
+        echo "security-wrapper: expected a static binary, but it is dynamically linked:" >&2
+        ${readelf} -hld $out/bin/security-wrapper >&2
+        exit 1
+      fi
     '';
 }
