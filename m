From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildRustCrate: adding a symlink from libblah-xxxxx.so to libblah.so
Date: Mon, 19 Feb 2018 11:01:49 +0000
Message-ID: <35171.patch.98c9ec363d8a@nixpkgs.nixlore.dev>
In-Reply-To: <35171@nixpkgs.nixlore.dev>
References: <35171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35171/commits/98c9ec363d8ae400236610539605472ee1b3b17c
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
index e36fab36bf97..c8a00e7ad710 100644
--- a/pkgs/build-support/rust/build-rust-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate.nix
@@ -282,6 +282,12 @@ let buildCrate = { crateName, crateVersion, crateAuthors, buildDependencies,
       if [ "$(ls -A target/lib)" ]; then
         mkdir -p $out/lib
         cp target/lib/* $out/lib #*/
+        for lib in $(ls target/lib); do
+          echo $lib | grep ${metadata}
+          if [[ "$?" -eq 0 ]]; then
+            ln -s $out/lib/$lib $out/lib/$(echo $lib | sed -e "s/-${metadata}//")
+          fi
+        done
       fi
       if [ "$(ls -A target/build)" ]; then # */
         mkdir -p $out/lib
