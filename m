From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/48] Fixing a typo
Date: Thu, 02 Nov 2017 20:08:28 +0000
Message-ID: <31150.patch.0e8ef4b666b1@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/0e8ef4b666b1af80c3d9490e30f8fa2c4ecf1413
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index b95662e26c0d..02f0ef6b2ed6 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -252,7 +252,7 @@ let buildCrate = { crateName, crateVersion, crateAuthors, buildDependencies,
        fi
 
       mkdir -p target/bin
-      echo "${crateBin}" | sed -n 1'p' 1 | tr ',' '\n' | while read BIN; do
+      echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do
          if [ ! -z "$BIN" ]; then
            build_bin $BIN
          fi
