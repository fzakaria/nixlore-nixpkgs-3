From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 08 Dec 2026 18:46:37 +0000
Message-ID: <599530.patch.584ea950ed1f@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530/commits/584ea950ed1f8e6aba188ead6fe0a205fb0e77a2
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

Also give zstd a 128 MiB window (--long=27), up from 8 MiB. That is the
largest window decoders accept without extra options, so plain
`zstd -d`, `tar --zstd` and Nix itself still unpack the tarballs.

Assisted-by: Claude Opus 5.5
---
 nixos/lib/make-channel.nix          | 15 ++++++---
 pkgs/top-level/make-tarball.nix     | 19 +++++++++---
 pkgs/top-level/tarball-file-list.py | 48 +++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/top-level/tarball-file-list.py

diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
index 098be3237dae..e873fc8ccdcf 100644
--- a/nixos/lib/make-channel.nix
+++ b/nixos/lib/make-channel.nix
@@ -35,6 +35,7 @@ pkgs.releaseTools.makeSourceTarball {
     NIX_STATE_DIR=$TMPDIR nix-env -f ../$releaseName/default.nix -qaP --meta --show-trace --xml \* > /dev/null
     cd ..
     chmod -R u+w $releaseName
+    ${pkgs.python3Minimal.interpreter} ${../../pkgs/top-level/tarball-file-list.py} $releaseName > tarball-files
 
     # The compression tasks are shortlived; use all available CPUs (-T0) to
     # prioritize fast channel advancement.
@@ -47,23 +48,27 @@ pkgs.releaseTools.makeSourceTarball {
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
 
+    # A 128 MiB window (--long=27) lets zstd match data much further back than
+    # the default 8 MiB, and is the largest that decoders accept by default.
     tar \
       --create \
       --file="$out/tarballs/$releaseName.tar.zst" \
-      --use-compress-program="zstd -19 -T0" \
+      --use-compress-program="zstd -19 --long=27 -T0" \
       --absolute-names \
       --owner=0 \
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
index eeaea8a32f36..66c2535ad91f 100644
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
@@ -78,15 +83,18 @@ pkgs.releaseTools.sourceTarball {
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
 
+    # A 128 MiB window (--long=27) lets zstd match data much further back than
+    # the default 8 MiB, and is the largest that decoders accept by default.
     tar \
       --create \
-      --use-compress-program="zstd -19 -T0" \
+      --use-compress-program="zstd -19 --long=27 -T0" \
       --file=$out/tarballs/$releaseName.tar.zst \
       --absolute-names \
       --transform="s|^$src|$releaseName|g" \
@@ -95,10 +103,11 @@ pkgs.releaseTools.sourceTarball {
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
index 000000000000..5cd0986dd370
--- /dev/null
+++ b/pkgs/top-level/tarball-file-list.py
@@ -0,0 +1,48 @@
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
+def walk(path: str, dirs: list[str], files: list[str]) -> None:
+    dirs.append(path)
+    with os.scandir(path) as entries:
+        for entry in entries:
+            if entry.is_dir(follow_symlinks=False):
+                walk(entry.path, dirs, files)
+            else:
+                files.append(entry.path)
+
+
+def file_key(path: str) -> tuple[bool, str, str, str]:
+    name = os.path.basename(path)
+    ext = os.path.splitext(name)[1]
+    if ext == ".nix":
+        return (True, "", "", path)
+    return (False, ext, name, path)
+
+
+def main() -> None:
+    dirs: list[str] = []
+    files: list[str] = []
+    for arg in sys.argv[1:]:
+        walk(arg, dirs, files)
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
