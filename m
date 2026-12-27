From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] inTreeCargoUpdater: init
Date: Sun, 27 Dec 2026 09:16:59 +0000
Message-ID: <607971.patch.e0010a711ab2@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/e0010a711ab2ad638527ae811461777570d60304
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091659.NpyhVgd31Azv_BKy7uNzJvp8uoFqsQa99GOXzJIQXW4@z>

---
 pkgs/README.md                                | 16 ++++
 pkgs/common-updater/in-tree-cargo-updater.nix | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 91 insertions(+)
 create mode 100644 pkgs/common-updater/in-tree-cargo-updater.nix

diff --git a/pkgs/README.md b/pkgs/README.md
index e3a1d69d34f2..5d3da560734e 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1128,6 +1128,22 @@ Similar to `gitUpdater`, but updates the `rev` and `version` attribute per [Nixp
 
 <!-- TODO: Describe `httpTwoLevelsUpdater`? -->
 
+#### `inTreeCargoUpdater`
+
+Used for Rust packages whose source lives in Nixpkgs.
+It updates the dependencies in `Cargo.lock`, ignoring crate versions published less than 7 days ago.
+If anything changed, it also bumps the patch version in `Cargo.toml` and in the Nix file, because [nixpkgs-update](https://github.com/NixOS/nixpkgs-update) ignores updates that do not change the version.
+The Nix file must contain the version as a literal string.
+
+```nix
+{
+  passthru.updateScript = inTreeCargoUpdater {
+    crateDir = ./.;
+    packageFile = ./package.nix;
+  };
+}
+```
+
 #### `directoryListingUpdater`
 
 TODO...
diff --git a/pkgs/common-updater/in-tree-cargo-updater.nix b/pkgs/common-updater/in-tree-cargo-updater.nix
new file mode 100644
index 000000000000..1fbfaf3876c0
--- /dev/null
+++ b/pkgs/common-updater/in-tree-cargo-updater.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  writeShellApplication,
+  cargo,
+  coreutils,
+  gnugrep,
+  gnused,
+  rustc,
+}:
+
+{
+  # Directory containing the Cargo.toml and Cargo.lock
+  crateDir,
+  # Nix file containing the version of the package as a literal string
+  packageFile,
+}:
+
+let
+  updateScript = writeShellApplication {
+    name = "in-tree-cargo-update-script";
+    runtimeInputs = [
+      cargo
+      coreutils
+      gnugrep
+      gnused
+      rustc
+    ];
+    text = ''
+      crate_dir="$1"
+      package_file="$2"
+      manifest="$crate_dir/Cargo.toml"
+      lockfile="$crate_dir/Cargo.lock"
+
+      old_version="$UPDATE_NIX_OLD_VERSION"
+      if [[ ! "$old_version" =~ ^([0-9]+\.[0-9]+)\.([0-9]+)$ ]]; then
+        echo "Version '$old_version' is not of the form x.y.z" >&2
+        exit 1
+      fi
+      new_version="''${BASH_REMATCH[1]}.$(( BASH_REMATCH[2] + 1 ))"
+
+      version_line="^\s*version = \"''${old_version//./\\.}\";?$"
+      for file in "$manifest" "$package_file"; do
+        if [[ "$(grep --extended-regexp --count "$version_line" "$file")" != 1 ]]; then
+          echo "Expected exactly one line setting version $old_version in $file" >&2
+          exit 1
+        fi
+      done
+
+      cargo_update=(
+        cargo update
+        --config 'registry.global-min-publish-age="7 days"'
+        --manifest-path "$manifest"
+      )
+
+      old_lock="$(sha256sum "$lockfile")"
+      "''${cargo_update[@]}"
+      if [[ "$(sha256sum "$lockfile")" == "$old_lock" ]]; then
+        echo "No dependency updates available" >&2
+        exit 0
+      fi
+
+      sed --in-place --regexp-extended \
+        "/$version_line/s/\"[^\"]+\"/\"$new_version\"/" \
+        "$manifest" "$package_file"
+      "''${cargo_update[@]}" --workspace
+    '';
+  };
+in
+[
+  (lib.getExe updateScript)
+  crateDir
+  packageFile
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..01456f8a10fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -198,6 +198,8 @@ with pkgs;
 
   httpTwoLevelsUpdater = callPackage ../common-updater/http-two-levels-updater.nix { };
 
+  inTreeCargoUpdater = callPackage ../common-updater/in-tree-cargo-updater.nix { };
+
   unstableGitUpdater = callPackage ../common-updater/unstable-updater.nix { };
 
   inherit (nix-update) nix-update-script;
