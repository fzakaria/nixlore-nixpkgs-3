From: "Nathan van Doorn" <nathan@myrtlesoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: fix linking problems
Date: Fri, 18 Oct 2019 10:31:14 +0000
Message-ID: <71326.patch.00d5ec82964f@nixpkgs.nixlore.dev>
In-Reply-To: <71326@nixpkgs.nixlore.dev>
References: <71326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71326/commits/00d5ec82964f4e3a6c2cf9cd1f4b0145cd377e8c
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-crate/build-crate.nix     | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index e0a52e62561b..adeea3a0895f 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -77,18 +77,6 @@
     EXTRA_LIB=""
     CRATE_NAME=$(echo ${libName} | sed -e "s/-/_/g")
 
-    if [[ -e target/link_ ]]; then
-      EXTRA_BUILD="$(cat target/link_) $EXTRA_BUILD"
-    fi
-
-    if [[ -e "${libPath}" ]]; then
-       build_lib ${libPath}
-    elif [[ -e src/lib.rs ]]; then
-       build_lib src/lib.rs
-    elif [[ -e src/${libName}.rs ]]; then
-       build_lib src/${libName}.rs
-    fi
-
     echo "$EXTRA_LINK_SEARCH" | while read i; do
        if [[ ! -z "$i" ]]; then
          for lib in $i; do
@@ -116,6 +104,19 @@
        tr '\n' ' ' < target/link > target/link_
        LINK=$(cat target/link_)
     fi
+
+    if [[ -e target/link_ ]]; then
+      EXTRA_BUILD="$(cat target/link_) $EXTRA_BUILD"
+    fi
+
+    if [[ -e "${libPath}" ]]; then
+       build_lib ${libPath}
+    elif [[ -e src/lib.rs ]]; then
+       build_lib src/lib.rs
+    elif [[ -e src/${libName}.rs ]]; then
+       build_lib src/${libName}.rs
+    fi
+
     ${lib.optionalString (crateBin != "") ''
     printf "%s\n" "${crateBin}" | head -n1 | tr -s ',' '\n' | while read -r BIN_NAME BIN_PATH; do
       mkdir -p target/bin
