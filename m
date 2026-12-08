From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 08 Dec 2026 18:46:37 +0000
Message-ID: <599530.patch.a225b13e4876@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530/commits/a225b13e487624f9cfb9ac15d022025069f8ee19
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compression works best when similar files are close together, but using
--sort=name keeps lockfiles too far apart for deduplication.

Change the generation of tarballs to sort files in the following order:

1. All directories
2. Non-nix files, sorted by file extension, then by name, then by path
3. Nix files, sorted by full path

Assisted-by: Claude Opus 5.5
---
 nixos/lib/make-channel.nix          | 11 ++++---
 pkgs/top-level/make-tarball.nix     | 15 +++++++---
 pkgs/top-level/tarball-file-list.py | 46 +++++++++++++++++++++++++++++
 3 files changed, 64 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/top-level/tarball-file-list.py

diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
index 098be3237dae..0d97d80f278c 100644
--- a/nixos/lib/make-channel.nix
+++ b/nixos/lib/make-channel.nix
@@ -35,6 +35,7 @@ pkgs.releaseTools.makeSourceTarball {
     NIX_STATE_DIR=$TMPDIR nix-env -f ../$releaseName/default.nix -qaP --meta --show-trace --xml \* > /dev/null
     cd ..
     chmod -R u+w $releaseName
+    ${pkgs.python3Minimal.interpreter} ${../../pkgs/top-level/tarball-file-list.py} $releaseName > tarball-files
 
     # The compression tasks are shortlived; use all available CPUs (-T0) to
     # prioritize fast channel advancement.
@@ -47,10 +48,11 @@ pkgs.releaseTools.makeSourceTarball {
       --group=0 \
       --numeric-owner \
       --format=gnu \
-      --sort=name \
       --mtime="@$SOURCE_DATE_EPOCH" \
       --hard-dereference \
-      $releaseName
+      --no-recursion \
+      --null \
+      --files-from=tarball-files
 
     tar \
       --create \
@@ -61,9 +63,10 @@ pkgs.releaseTools.makeSourceTarball {
       --group=0 \
       --numeric-owner \
       --format=gnu \
-      --sort=name \
       --mtime="@$SOURCE_DATE_EPOCH" \
       --hard-dereference \
-      $releaseName
+      --no-recursion \
+      --null \
+      --files-from=tarball-files
   '';
 }
diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index eeaea8a32f36..fdd2c9c67b2b 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -65,6 +65,11 @@ pkgs.releaseTools.sourceTarball {
   distPhase = ''
     mkdir -p $out/tarballs
 
+    {
+      ${pkgs.python3Minimal.interpreter} ${./tarball-file-list.py} $src
+      printf '%s\0' $(pwd)/{.version-suffix,.git-revision}
+    } > tarball-files
+
     # The compression tasks are shortlived; use all available CPUs (-T0) to
     # prioritize fast channel advancement.
     XZ_OPT="-T0" tar \
@@ -78,11 +83,12 @@ pkgs.releaseTools.sourceTarball {
       --group=0 \
       --numeric-owner \
       --format=gnu \
-      --sort=name \
       --mtime="@$SOURCE_DATE_EPOCH" \
       --mode=ug+w \
       --hard-dereference \
-      $src $(pwd)/{.version-suffix,.git-revision}
+      --no-recursion \
+      --null \
+      --files-from=tarball-files
 
     tar \
       --create \
@@ -95,10 +101,11 @@ pkgs.releaseTools.sourceTarball {
       --group=0 \
       --numeric-owner \
       --format=gnu \
-      --sort=name \
       --mtime="@$SOURCE_DATE_EPOCH" \
       --mode=ug+w \
       --hard-dereference \
-      $src $(pwd)/{.version-suffix,.git-revision}
+      --no-recursion \
+      --null \
+      --files-from=tarball-files
   '';
 }
diff --git a/pkgs/top-level/tarball-file-list.py b/pkgs/top-level/tarball-file-list.py
new file mode 100644
index 000000000000..5b911d7e11a9
--- /dev/null
+++ b/pkgs/top-level/tarball-file-list.py
@@ -0,0 +1,46 @@
+"""
+Print, NUL-separated, every path under the given directories in the order
+they should be put into a nixpkgs tarball.
+
+This prints, in order:
+    - directory names
+    - all but .nix files, sorted by file extension, then by name, then by path
+    - all .nix files, sorted by path
+"""
+
+import itertools
+import os
+import sys
+
+
+def file_key(path: str) -> tuple[int, str, str, str]:
+    name = os.path.basename(path)
+    ext = os.path.splitext(name)[1]
+    if ext == ".nix":
+        return (1, "", "", path)
+    return (0, ext, name, path)
+
+
+def main() -> None:
+    dirs: list[str] = []
+    files: list[str] = []
+    for arg in sys.argv[1:]:
+        for dirpath, dirnames, filenames in os.walk(arg, onerror=sys.exit):
+            dirs.append(dirpath)
+            files.extend(os.path.join(dirpath, name) for name in filenames)
+            # os.walk() includes symlinks to directories in dirnames, but
+            # doesn't follow them.
+            for name in dirnames:
+                path = os.path.join(dirpath, name)
+                if os.path.islink(path):
+                    files.append(path)
+
+    dirs.sort()
+    files.sort(key=file_key)
+
+    for path in itertools.chain(dirs, files):
+        print(path, end="\0")
+
+
+if __name__ == "__main__":
+    main()
