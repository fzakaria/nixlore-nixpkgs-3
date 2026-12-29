From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-11-09 -> 0-unstable-2026-12-27
Date: Tue, 29 Dec 2026 00:29:41 +0000
Message-ID: <608744.patch.8c3df323332e@nixpkgs.nixlore.dev>
In-Reply-To: <608744@nixpkgs.nixlore.dev>
References: <608744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608744/commits/8c3df323332e2d05c24b2a5c342c11527172e4df
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 0ed75a9da222..b0c6b6f32644 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -9,19 +9,25 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-27";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "02b9c9469069fa0c4f92acccb093a1c880532faf";
-    hash = "sha256-fxb+NOuqKQ2/asrrrGnxXCDo9rl8tizZoqzjDE6ios8=";
+    rev = "d67513f0cf50e0b7c22347bfad51a24b50564801";
+    hash = "sha256-aE9BZOqtepjGVD5NcdzpNpNcGYQHZsf2soHiq0aheYE=";
   };
 
-  cargoHash = "sha256-yUO4bPRMqyq7EQ6WGCEx/XPxVIpbxOdinS8RjGIjAdg=";
+  cargoHash = "sha256-mugZilR1zie7FvCjKUqkDSzb/h7Gab393kmk/EUfrHg=";
 
   cargoBuildFlags = [ "--workspace" ];
 
+  # Nix sandbox forbids setting setuid bits.
+  checkFlags = [
+    "--skip"
+    "test_create_keeps_permission_and_set_id_bits"
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ zstd ];
