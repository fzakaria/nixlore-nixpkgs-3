From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] Crate name cannot contain '-'
Date: Thu, 02 Nov 2017 20:08:22 +0000
Message-ID: <31150.patch.a99ef129d0c9@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/a99ef129d0c9e2e275f8adbe71bb2efe40537e64
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 30576c454964..ceb10b80675a 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -28,6 +28,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
           optLevel = if release then 3 else 0;
           rustcOpts = (if release then "-C opt-level=3" else "-C debuginfo=2");
           rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
+          crateName_ = lib.strings.replaceStrings ["-"] ["_"] crateName;
           version_ = lib.splitString "-" crateVersion;
           versionPre = if lib.tail version_ == [] then "" else builtins.elemAt version_ 1;
           version = lib.splitString "." (lib.head version_);
@@ -225,7 +226,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
          if [ ! -z "$i" ]; then
            for lib in $i; do
              echo "-L $lib" >> target/link
-             L=$(echo $lib | sed -e "s#$(pwd)/target/build#$out#")
+             L=$(echo $lib | sed -e "s#$(pwd)/target/build#$out/lib#")
              echo "-L $L" >> target/link.final
            done
          fi
@@ -256,7 +257,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
          fi
       done
       if [[ (-z "${crateBin}") && (-e src/main.rs) ]]; then
-         build_bin ${crateName} src/main.rs
+         build_bin ${crateName_} src/main.rs
       fi
       # Remove object files to avoid "wrong ELF type"
       find target -type f -name "*.o" -print0 | xargs -0 rm -f
@@ -272,9 +273,6 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
         mkdir -p $out/lib
         cp target/link.final $out/lib/link
       fi
-      # if [ "$(ls -A target/deps)" ]; then
-      # cp target/deps/* $out # */
-      # fi
       if [ "$(ls -A target/lib)" ]; then
         mkdir -p $out/lib
         cp target/lib/* $out/lib #*/
