From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/48] Fixing the "[ integer" error when building binaries
Date: Thu, 02 Nov 2017 20:08:30 +0000
Message-ID: <31150.patch.457f9f580a50@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/457f9f580a50371d4b1337a1fc56925e4aba78b0
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 02f0ef6b2ed6..49b2c891589e 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -111,7 +111,7 @@ let buildCrate = { crateName, crateVersion, crateAuthors, buildDependencies,
         crate_name=$1
         crate_name_=$(echo $crate_name | sed -e "s/-/_/g")
 	main_file=""
-	if [ ! -z $2 ]; then
+	if [[ ! -z $2 ]]; then
           main_file=$2
 	fi
 	echo_build_heading $@
