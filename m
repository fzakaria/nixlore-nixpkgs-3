From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] FIxing compilation issues with paths for some crates in rust-utils
Date: Wed, 02 Aug 2017 15:54:12 +0000
Message-ID: <27875.patch.c642489a301f@nixpkgs.nixlore.dev>
In-Reply-To: <27875@nixpkgs.nixlore.dev>
References: <27875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27875/commits/c642489a301f4b672fdf1701384f15c9148c709e
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 1f1588632087..d509ac209e51 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -99,19 +99,23 @@ let buildCrate = { crateName, crateVersion, dependencies, complete, crateFeature
       echo "$EXTRA_LINK_SEARCH" | while read i; do
          if [ ! -z "$i" ]; then
            echo "-L $i" >> target/link
-           L=$(echo $i | sed -e "s#target/build#$out#")
+           echo "EXTRA_LINK_SEARCH, i = $i"
+           L=$(echo $i | sed -e "s#$(pwd)/target/build#$out#")
            echo "-L $L" >> target/link.final
          fi
       done
       echo "$EXTRA_LINK" | while read i; do
          if [ ! -z "$i" ]; then
            echo "-l $i" >> target/link
+           echo "EXTRA_LINK, i = $i"
            echo "-l $i" >> target/link.final
          fi
       done
 
       if [ -e target/link ]; then
          LINK=$(cat target/link)
+         sort target/link.final | uniq > target/link.final.sorted
+         mv target/link.final.sorted target/link.final
       fi
 
       mkdir -p target/bin
