From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] attic-client: build with nix 2.35, drop unnecessary boost input
Date: Wed, 30 Dec 2026 17:16:38 +0000
Message-ID: <609506.patch.4dfe595054cc@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/4dfe595054cccf168021f7047fe8eb739132e645
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with the previous commits, the correct boost version is propagated
by nix libraries. Also the client seems to build perfectly fine with 2.34.
---
 pkgs/by-name/at/attic-client/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 675bc0f594e7..53ab36bb47fd 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -18,7 +18,7 @@ let
   # Only the attic-client crate builds against the Nix C++ libs
   # This derivation is also used to build the server
   needNixInclude = lib.elem "attic-client" crates;
-  nix = nixVersions.nix_2_34;
+  nix = nixVersions.nix_2_35;
 in
 
 rustPlatform.buildRustPackage {
@@ -39,14 +39,12 @@ rustPlatform.buildRustPackage {
     installShellFiles
   ];
 
-  buildInputs = [
-    boost
-  ]
-  ++ lib.optionals needNixInclude [ nix ]
-  ++ lib.optionals (lib.elem "attic-server" crates) [
-    sqlite
-    zstd
-  ];
+  buildInputs =
+    lib.optionals needNixInclude [ nix ]
+    ++ lib.optionals (lib.elem "attic-server" crates) [
+      sqlite
+      zstd
+    ];
 
   cargoBuildFlags = map (c: "--package=${c}") crates;
   cargoHash = "sha256-UGgM78QEWJ2QgbQhxEI+yLYXH6T4ey+1oenPTMlJ3GU=";
