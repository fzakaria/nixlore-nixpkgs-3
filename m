From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/57] sccache: restrict distributed builds to supported platforms
Date: Sat, 26 Dec 2026 21:42:43 +0000
Message-ID: <607782.patch.97a3a056ab07@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/97a3a056ab072ac2c1fc69be8aea468e656bd05c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 58e41251e5f9093c74e517aed34d81c0bba34450)
---
 pkgs/by-name/sc/sccache/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 219934df1dc5..ff4a10c3df5f 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -86,5 +86,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       anish
     ];
     license = lib.licenses.asl20;
+  }
+  // lib.optionalAttrs distributed {
+    # sccache-dist only builds on these platforms
+    # https://github.com/mozilla/sccache/blob/v0.21.0/src/bin/sccache-dist/main.rs#L38-L53
+    platforms =
+      lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64)
+      ++ lib.platforms.freebsd;
   };
 })
