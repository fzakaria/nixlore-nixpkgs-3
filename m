From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Fixing symlink_dependencies --buildDep
Date: Mon, 19 Feb 2018 11:01:52 +0000
Message-ID: <35171.patch.218e696b843c@nixpkgs.nixlore.dev>
In-Reply-To: <35171@nixpkgs.nixlore.dev>
References: <35171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35171/commits/218e696b843c4e4dd48852cd3c75d7f33cbd1699
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
index 5b79ff7fee5f..ce7e079bef81 100644
--- a/pkgs/build-support/rust/build-rust-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate.nix
@@ -66,7 +66,7 @@ let makeDeps = dependencies:
         i=$1
 	dest=target/deps
 	if [ ! -z "$2" ]; then
-           if [[ "$2" -eq "--buildDep" ]]; then
+           if [[ "$2" == "--buildDep" ]]; then
              dest=target/buildDeps
            fi
 	fi
@@ -87,8 +87,12 @@ let makeDeps = dependencies:
         symlink_dependency $i
       done
       for i in ${completeBuildDepsDir}; do
+         echo "BUILDDEPS"
          symlink_dependency $i --buildDep
       done
+      echo ">>>>>>>>>>>>>>"
+      find target/buildDeps
+      echo "<<<<<<<<<<<<<<"
       if [[ -e target/link ]]; then
         sort -u target/link > target/link.sorted
         mv target/link.sorted target/link
