From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu: Disable pie if -static-pie/pie is broken
Date: Sun, 15 Mar 2026 11:00:31 +0000
Message-ID: <500039.patch.8d876aa5ceaa@nixpkgs.nixlore.dev>
In-Reply-To: <500039@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039/commits/8d876aa5ceaae794db7a4b4d4bd5aa78eea2b527
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building pkgsStatic.qemu-user for aarch64, -static-pie is broken
in a way that the configure script does not detect, since it still it
still compiles and links, but the resulting executable crashes at
runtime. This causes PIE to still be enabled, resulting in linker errors
and/or broken executables, depending on exact configuration.

Add a specific workaround to check if -static-pie/-pie (depending on
isStatic) is broken, and add --disable-pie to configureFlagsArray if it
is.
---
 pkgs/by-name/qe/qemu/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..ae8dfcf91f23 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -310,6 +310,25 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "'../VERSION'" "'../QEMU_VERSION'"
     substituteInPlace python/qemu/machine/machine.py \
       --replace-fail /var/tmp "$TMPDIR"
+  ''
+  # Works around: https://github.com/NixOS/nixpkgs/issues/464805
+  # See also: https://gitlab.com/qemu-project/qemu/-/blob/v10.2.1/meson.build?ref_type=tags#L462-482
+  #
+  # QEMU meson.build checks if PIE works by testing if compiling and linking a program works.
+  # On e.g. aarch64, this is insufficient, since the program may still fail at runtime.
+  # Add our own explicit runtime check here.
+  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    pieFlag="${if stdenv.hostPlatform.isStatic then "-static-pie" else "-pie"}"
+
+    cat > tmp-pie-test.c <<END
+      int main() {}
+    END
+
+    if ! $CC -fPIE "$pieFlag" -o tmp-pie-test tmp-pie-test.c \
+        || ! ${stdenv.hostPlatform.emulator buildPackages} ./tmp-pie-test; then
+      # Nope, PIE doesn't work
+      configureFlagsArray+=(--disable-pie)
+    fi
   '';
 
   configureFlags = [
