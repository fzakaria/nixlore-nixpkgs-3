From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fixing compilation for some crates (backtrace-sys for instance)
Date: Tue, 18 Apr 2017 09:45:12 +0000
Message-ID: <24991.patch.f72a9283d672@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991/commits/f72a9283d672645749326ee202764f348d696adb
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 565b52794712..0004085fffe5 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -1,3 +1,8 @@
+# Copyright 2017 Pierre-Étienne Meunier
+#
+# This file is licensed under the Apache-2.0 license, and under the
+# MIT license, at your convenience.
+
 { lib, buildPlatform, stdenv }:
 
 let buildCrate = { crateName, crateVersion, dependencies, complete, crateFeatures, libName, build, release, libPath, crateType, metadata, crateBin, finalBins, verboseBuild }:
@@ -54,7 +59,7 @@ let buildCrate = { crateName, crateVersion, dependencies, complete, crateFeature
       if [[ ! -z "${build}" ]] ; then
          echo "$boldgreen" "Building ${build} (${libName})" "$norm"
          mkdir -p target/build/${crateName}
-         rustc --crate-name build_script_build ${build} --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow
+         rustc --crate-name build_script_build ${build} --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $(cat target/link)
          mkdir -p target/build/${crateName}.out
          export RUST_BACKTRACE=1
          BUILD_OUT_DIR="-L $OUT_DIR"
