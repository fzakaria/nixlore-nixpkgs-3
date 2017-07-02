From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildSupport/doc-helpers: add distributeManpages
Date: Sun, 02 Jul 2017 23:24:43 +0000
Message-ID: <27068.patch.d837f22fdef8@nixpkgs.nixlore.dev>
In-Reply-To: <27068@nixpkgs.nixlore.dev>
References: <27068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27068/commits/d837f22fdef8257ae9a9870841da83fcf39c7799
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some package distributions come with a flat folder containing all manpages.
Those need to be put into a fixed folder structure, and `distributeManpages`
does that.
---
 pkgs/build-support/doc-helpers.nix | 54 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/build-support/doc-helpers.nix

diff --git a/pkgs/build-support/doc-helpers.nix b/pkgs/build-support/doc-helpers.nix
new file mode 100644
index 000000000000..690fc9548ed6
--- /dev/null
+++ b/pkgs/build-support/doc-helpers.nix
@@ -0,0 +1,54 @@
+{ writeScript, bash }:
+let
+
+  /* takes a folder and distributes all manpages
+   * to their needed file structure (man/man1/…)
+   * inside outpath.
+   *
+   * Example: ${distributeManpages} "./manpages" "$out"
+   */
+  distributeManpages = writeScript "distribute-manpages.sh" ''
+    #!${bash}/bin/bash
+    set -e; set -o pipefail
+    folder=$(realpath -Le "$1")
+    outpath=$(realpath -Le "$2")
+    # are there more pages than 0–9?
+    echo "distributing manpages from \"$folder\" to \"$outpath/man\""
+    pushd "$folder"
+    for i in $(seq 0 9); do
+      for f in $(find -name "*.$i"); do
+        to="$outpath/man/man$i"
+        install -D --target-directory "$to" "$f"
+      done
+    done
+    popd
+  '';
+
+  tests = {
+
+    distributeManpagesExample = ''
+      mkdir in man
+      infiles="in/a.1 in/b.1 in/a.2 in/c.3 in/x.y"
+      outfiles="man/man1/a.1 man/man1/b.1 man/man2/a.2 man/man3/c.3"
+      touch $infiles
+      mkdir $out
+      ${distributeManpages} in $out
+      (for f in $outfiles; do
+         [[ -a "$out/$f" ]]
+      done) || (echo -e "is:\n$(find man/)"; \
+                echo -e "should be:\n$(echo "$outfiles" | tr ' ' '\n')")
+    '';
+
+    missingFolderError = ''
+      ${distributeManpages} foo . \
+        && (echo "should fail without input folder"; exit 1)
+      mkdir bar
+      ${distributeManpages} bar "" \
+        && (echo "should fail without output folder"; exit 1)
+    '';
+  };
+
+in {
+  inherit distributeManpages;
+  __tests = tests;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3b82b4be0ae..58ffa9d0372a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -100,6 +100,8 @@ with pkgs;
 
   diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
 
+  distributeManpages = (callPackage ../build-support/doc-helpers.nix {}).distributeManpages;
+
   dockerTools = callPackage ../build-support/docker { };
 
   docker_compose = pythonPackages.docker_compose;
