From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-support/composer: add `buildComposerPackage`
Date: Thu, 13 Feb 2020 17:58:51 +0000
Message-ID: <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <80037@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037/commits/57b5fb15f6a0059c7d98836ac65db363091371c5
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wood <david.wood@codeplay.com>
---
 pkgs/build-support/composer/default.nix       | 35 +++++++++++
 pkgs/build-support/composer/fetchcomposer.nix | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/build-support/composer/default.nix
 create mode 100644 pkgs/build-support/composer/fetchcomposer.nix

diff --git a/pkgs/build-support/composer/default.nix b/pkgs/build-support/composer/default.nix
new file mode 100644
index 000000000000..ed20af02ba30
--- /dev/null
+++ b/pkgs/build-support/composer/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchComposer }:
+
+{ name ? "${args.pname}-${args.version}"
+, src ? null
+, srcs ? null
+, composerHash ? "unset"
+, composerHashAlgo ? "sha256"
+, composerAttrs ? {}
+, ...
+} @ args:
+
+let
+  composerDeps = fetchComposer ({
+    inherit name src srcs;
+    hash = composerHash;
+    hashAlgo = composerHashAlgo;
+  } // composerAttrs);
+in
+stdenv.mkDerivation (args // {
+  inherit composerDeps;
+
+  # `vendor` directory is copied into `sourceRoot` during `postUnpack` so that it is available
+  # to patch.
+  postUnpack = ''
+    mkdir -p $sourceRoot/vendor
+    cp -r $composerDeps/* $sourceRoot/vendor
+
+    # Respect `dontMakeSourcesWritable` variable from `unpackPhase`.
+    if [ "''\${dontMakeSourcesWritable:-0}" != 1 ]; then
+        chmod -R u+w -- "$sourceRoot/vendor"
+    fi
+  '';
+
+  passthru = { inherit composerDeps; } // (args.passthru or {});
+})
diff --git a/pkgs/build-support/composer/fetchcomposer.nix b/pkgs/build-support/composer/fetchcomposer.nix
new file mode 100644
index 000000000000..c16539c55269
--- /dev/null
+++ b/pkgs/build-support/composer/fetchcomposer.nix
@@ -0,0 +1,63 @@
+{ stdenv, cacert, composer, git, openssh, jq }:
+
+{ name ? "composer-deps", hash, hashAlgo, ... } @ args:
+stdenv.mkDerivation ({
+  name = "${name}-vendor";
+  buildInputs = [ jq ];
+  nativeBuildInputs = [ composer git ];
+
+  phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+
+  installPhase = ''
+    if [[ ! -f composer.lock ]]; then
+        echo
+        echo "ERROR: The composer.lock file doesn't exist"
+        echo
+        echo "composer.lock is needed to make sure that composerSha256 doesn't change"
+        echo "when the registry is updated."
+        echo
+
+        exit 1
+    fi
+
+    # Various composer configuration options need to be set to ensure reproducibility.
+    #
+    # - `autoloader-suffix` is used in the generated Composer autoloader, if this isn't set then it
+    #   will be randomly generated.
+    # - `github-protocols` forces HTTPS to be used when downloading from GitHub - this avoids
+    #   clones happening with SSH and trying to authenticate with a public key.
+    # - `preferred-install` forces cloning over zip downloads, which can fail due to rate limiting.
+    #   When zip downloads fail, cloning happens as a fallback, and that can cause
+    #   irreproducibility.
+    cat <<EOF >filter
+      .config."autoloader-suffix" = "nixfetchcomposer" |
+      .config."github-protocols" = ["https"] |
+      .config."preferred-install" = "source"
+    EOF
+
+    # Apply filter to `composer.json`.
+    jq -f filter composer.json > composer.json.tmp
+    mv composer.json.tmp composer.json
+
+    # Cannot use `COMPOSER_VENDOR_DIR` to install directly to `$out`, some packages use Composer
+    # events (`post-update`, `post-autoload-dump`, etc.) to require files relative to `vendor-dir`
+    # (which they request from `getComposer()->getConfig()->get(..)`) - unfortunately, this appears
+    # to return the default vendor path, not `COMPOSER_VENDOR_DIR`, so the file that they are
+    # looking for isn't found.
+    composer install -o
+
+    # Remove the `.git` folder in each dependency directory, these aren't reproducible or required.
+    find vendor/ -name .git -type d -print0 | xargs -0 rm -r --
+
+    mv vendor/ $out/
+  '';
+
+  GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  outputHashAlgo = hashAlgo;
+  outputHashMode = "recursive";
+  outputHash = hash;
+
+  impureEnvVars = stdenv.lib.fetchers.proxyImpureEnvVars;
+  preferLocalBuild = true;
+} // (builtins.removeAttrs args [ "name" "hash" "hashAlgo" ]))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17bd3fc93ef3..b4cb0d7801bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -370,6 +370,11 @@ in
 
   fetchzip = callPackage ../build-support/fetchzip { };
 
+  fetchComposer = callPackage ../build-support/composer/fetchcomposer.nix {
+    inherit (phpPackages) composer;
+  };
+  buildComposerPackage = callPackage ../build-support/composer { };
+
   fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
 
   fetchFromGitHub = callPackage ../build-support/fetchgithub {};
