From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/48] Replacing a rm $(find) with find | xargs rm
Date: Thu, 02 Nov 2017 20:08:07 +0000
Message-ID: <31150.patch.4ce91eeff61d@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/4ce91eeff61d6ef67127cd0d2bbfae10115884e6
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 9b1fc5ca4cb1..5afcd7edf677 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -244,7 +244,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
            $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
       fi
       # Remove object files to avoid "wrong ELF type"
-      rm -f $(find target -name "*.o")
+      find target -type f -name "*.o" -print0 | xargs -0 rm -f
     '' + finalBins;
 
     installCrate = crateName: ''
