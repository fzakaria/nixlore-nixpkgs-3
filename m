From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] rust/rustc-wrapper: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:15:00 +0000
Message-ID: <519141.patch.4f748d16f772@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/4f748d16f7720aad323ec443485a687b27acc6f3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/rustc-wrapper/default.nix            | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 6b4de1c2964d..2560f58485bf 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -7,7 +7,13 @@
   shell ? runtimeShell,
 }:
 let
-  sysrootFlag = lib.optionalString (sysroot != null) "--sysroot ${sysroot}";
+  inherit (lib)
+    concatMapStrings
+    escapeShellArg
+    optionalString
+    remove
+    ;
+  sysrootFlag = optionalString (sysroot != null) "--sysroot ${sysroot}";
 
   # Upstream rustc still assumes that musl = static[1].  The fix for
   # this is to disable crt-static by default for non-static musl
@@ -25,7 +31,7 @@ let
   # applied to the target.  It's fine to do this for -crt-static,
   # because rustc does not support +crt-static host platforms
   # anyway.
-  defaultArgs = lib.optionalString (
+  defaultArgs = optionalString (
     with rustc-unwrapped.stdenv.targetPlatform; isMusl && !isStatic
   ) "-C target-feature=-crt-static";
 in
@@ -61,19 +67,19 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
     ln -s ${rustc-unwrapped}/bin/* $out/bin
     rm $out/bin/{rustc,rustdoc}
     substitute ${./rustc-wrapper.sh} $out/bin/rustc \
-      --replace-fail "@shell@" ${lib.escapeShellArg shell} \
-      --replace-fail "@sysrootFlag@" ${lib.escapeShellArg sysrootFlag} \
-      --replace-fail "@defaultArgs@" ${lib.escapeShellArg defaultArgs} \
-      --replace-fail "@prog@" ${lib.escapeShellArg rustc-unwrapped}/bin/rustc \
+      --replace-fail "@shell@" ${escapeShellArg shell} \
+      --replace-fail "@sysrootFlag@" ${escapeShellArg sysrootFlag} \
+      --replace-fail "@defaultArgs@" ${escapeShellArg defaultArgs} \
+      --replace-fail "@prog@" ${escapeShellArg rustc-unwrapped}/bin/rustc \
       --replace-fail "@extraFlagsVar@" "NIX_RUSTFLAGS"
     substitute ${./rustc-wrapper.sh} $out/bin/rustdoc \
-      --replace-fail "@shell@" ${lib.escapeShellArg shell} \
-      --replace-fail "@sysrootFlag@" ${lib.escapeShellArg sysrootFlag} \
-      --replace-fail "@defaultArgs@" ${lib.escapeShellArg defaultArgs} \
-      --replace-fail "@prog@" ${lib.escapeShellArg rustc-unwrapped}/bin/rustdoc \
+      --replace-fail "@shell@" ${escapeShellArg shell} \
+      --replace-fail "@sysrootFlag@" ${escapeShellArg sysrootFlag} \
+      --replace-fail "@defaultArgs@" ${escapeShellArg defaultArgs} \
+      --replace-fail "@prog@" ${escapeShellArg rustc-unwrapped}/bin/rustdoc \
       --replace-fail "@extraFlagsVar@" "NIX_RUSTDOCFLAGS"
     chmod +x $out/bin/{rustc,rustdoc}
-    ${lib.concatMapStrings (output: "ln -s ${rustc-unwrapped.${output}} \$${output}\n") (
-      lib.remove "out" rustc-unwrapped.outputs
+    ${concatMapStrings (output: "ln -s ${rustc-unwrapped.${output}} \$${output}\n") (
+      remove "out" rustc-unwrapped.outputs
     )}
   ''
