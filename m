From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/wrappers: refuse to build non-static `security-wrapper`s
Date: Sat, 26 Dec 2026 18:21:13 +0000
Message-ID: <607723.patch.2dd5c2d43946@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723/commits/2dd5c2d43946c5e99236551bbad9d729c849cd5c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226182113.KEHW5wYAysKWaLpzBBd8jmVaOmtNl7TSmeqTXJ8vZ5Q@z>

---
 nixos/modules/security/wrappers/wrapper.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 0b54579dc634..aeacf4389cee 100644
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
@@ -39,5 +42,16 @@ stdenv.mkDerivation {
     + ''
       mkdir -p $out/bin
       $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
+    ''
+    + lib.optionalString stdenv.hostPlatform.isStatic ''
+      # PAM, sudo and friends execve these wrappers by path, so a wrapper with a
+      # PT_INTERP that does not exist on NixOS fails with ENOENT and takes all
+      # password authentication down with it. That is silent at build time, so
+      # check for it rather than shipping a broken setuid binary.
+      if ${readelf} -l $out/bin/security-wrapper | grep -q INTERP; then
+        echo "security-wrapper: expected a static binary, but it is dynamically linked:" >&2
+        ${readelf} -hld $out/bin/security-wrapper >&2
+        exit 1
+      fi
     '';
 }
