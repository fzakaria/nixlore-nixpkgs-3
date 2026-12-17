From: "MunsMan" <munsman.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] martin: adding support for aarch64-darwin
Date: Thu, 17 Dec 2026 19:55:01 +0000
Message-ID: <603904.patch.b446d82c4864@nixpkgs.nixlore.dev>
In-Reply-To: <603904@nixpkgs.nixlore.dev>
References: <603904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603904/commits/b446d82c48645f8093f5cc155a61e71593c2ecc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c01904e411d9be5f26b6a07d9ae43777a0fb6d6)
---
 pkgs/by-name/ma/martin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index e1f1c6ccbe5a..a8cdb8c8157a 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -93,6 +93,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     postgresqlTestHook
   ];
 
+  preCheck = ''
+    export MARTIN_BIN="$PWD/target/${stdenv.hostPlatform.rust.rustcTarget}/$cargoCheckType/martin"
+  '';
+
   # Tests are time-consuming and moved to passthru.tests.withCheck.
   doCheck = false;
 
