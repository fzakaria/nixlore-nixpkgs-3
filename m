From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/42] Setting $OUT_DIR to an absolute path
Date: Wed, 02 Aug 2017 15:54:11 +0000
Message-ID: <27875.patch.1557ba3e5d39@nixpkgs.nixlore.dev>
In-Reply-To: <27875@nixpkgs.nixlore.dev>
References: <27875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27875/commits/1557ba3e5d3979812d18241989dceeddc69c1e90
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index fc0045918df5..1f1588632087 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -43,7 +43,7 @@ let buildCrate = { crateName, crateVersion, dependencies, complete, crateFeature
       export TARGET="${buildPlatform.system}-gnu"
       export HOST="${buildPlatform.system}-gnu"
       export PROFILE=${if release then "release" else "debug"}
-      export OUT_DIR=target/build/${crateName}.out
+      export OUT_DIR=$(pwd)/target/build/${crateName}.out
 
       if [[ ! -z "${build}" ]] ; then
          echo "Building ${build}"
