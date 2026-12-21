From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] linux/kernel: simplify config linking and prune kernel sources in fewer passes
Date: Mon, 21 Dec 2026 23:11:56 +0000
Message-ID: <605757.patch.16460ea62ad0@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/16460ea62ad02a9fc93639fdde38e3fe0c029af3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prune drivers and unused architectures together, then retain headers,
linker scripts and build rules in one tree walk. Keep the arm headers
needed by arm64 and the sources used to rebuild kernel images.

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/build.nix | 64 ++++++++-----------------
 1 file changed, 19 insertions(+), 45 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 2659139272d2..045b0cac818d 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -410,13 +410,7 @@ lib.makeOverridable (
       export buildRoot="$NIX_BUILD_TOP/build"
       mkdir -- "$buildRoot"
 
-      echo "manual-config configurePhase buildRoot=$buildRoot pwd=$PWD"
-
-      if [ -f "$buildRoot/.config" ]; then
-        echo "Could not link $buildRoot/.config : file exists"
-        exit 1
-      fi
-      ln -sv ${configfile} $buildRoot/.config
+      ln -svT ${configfile} "$buildRoot/.config"
 
       # reads the existing .config file and prompts the user for options in
       # the current kernel source that are not found in the file.
@@ -489,14 +483,8 @@ lib.makeOverridable (
         unlink $modules/lib/modules/${modDirVersion}/build
       fi
 
-      # !!! No documentation on how much of the source tree must be kept
-      # If/when kernel builds fail due to missing files, you can add
-      # them here. Note that we may see packages requiring headers
-      # from drivers/ in the future; it adds 50M to keep all of its
-      # headers on 3.10 though.
-
-      # Keep source files for rebuilding images
-      find . -type f -name 'Kconfig*' -exec chmod u-w '{}' +
+      # Prune the source tree for external modules and image rebuilds.
+      # Mark entire subtrees to keep by making them read-only.
       chmod -R u-w drivers/firmware/efi/libstub
       ${lib.optionalString stdenv.hostPlatform.isx86 ''
         # As before, `bzImage` is a pain.
@@ -514,39 +502,25 @@ lib.makeOverridable (
         ''}
       ''}
 
-      # Remove unused arches
-      for d in $(cd arch/; ls); do
-        if [ -d "$buildRoot/arch/$d" ]; then continue; fi
-        if [ -d "$buildRoot/arch/arm64" ] && [ "$d" = arm ]; then continue; fi
-        find arch/$d -writable '(' '!' -type d -o -empty ')' -delete
+      # Skip headers from drivers and unused architectures, but retain
+      # their Kconfig files. arm64 also uses headers from arm.
+      prune=(drivers)
+      for dir in arch/*/; do
+        [[ -d "$buildRoot/$dir" ]] && continue
+        [[ $dir == arch/arm/ && -d "$buildRoot/arch/arm64" ]] && continue
+        prune+=("$dir")
       done
+      find "''${prune[@]}" ! -type d ! -name 'Kconfig*' -writable -delete
 
-      # Keep root and arch-specific Makefiles and install scripts
-      chmod u-w Makefile
-      find arch \
-        '(' -name Makefile -o -name install.sh ')' \
-        -exec chmod u-w '{}' +
-
-      # Remove all driver-specific code (50M of which is headers)
-      find drivers -writable '(' '!' -type d -o -empty ')' -delete
-
-      # Keep all headers
-      find .  -type f -name '*.h' -print0 | xargs -0 -r chmod u-w
-
-      # Keep linker scripts (they are required for out-of-tree modules on aarch64)
-      find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
-
-      # Keep rust Makefile
-      ${lib.optionalString withRust "chmod u-w rust/Makefile"}
-
-      # Keep whole scripts dir
-      chmod u-w -R scripts
-
-      # Delete everything not kept
-      find . -type f -perm -u=w -print0 | xargs -0 -r rm
+      # -writable above follows links from unused architectures into scripts.
+      chmod -R u-w scripts
 
-      # Delete empty directories
-      find -empty -type d -delete
+      # Keep headers, linker scripts (needed on aarch64) and build rules.
+      find . '(' -type f -perm -u=w \
+        ! -name 'Kconfig*' ! -name '*.h' ! -name '*.lds' \
+        ! -path './arch/*/Makefile' ! -path './arch/*/install.sh' \
+        ! -path ./Makefile ${optionalString withRust "! -path ./rust/Makefile"} \
+        -o -type d -empty ')' -delete
 
       if [[ -v modules ]]; then
         # Replace the individual kmodigest single‐module certificates (see
