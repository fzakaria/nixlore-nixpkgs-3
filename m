From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: 23.15.0 -> 27.33.0
Date: Sun, 27 Dec 2026 01:11:31 +0000
Message-ID: <607840.patch.89a1b3885457@nixpkgs.nixlore.dev>
In-Reply-To: <607840@nixpkgs.nixlore.dev>
References: <607840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607840/commits/89a1b3885457e3e738e1e37eafa5aa319267e503
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlify-cli/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index 4765aeb9b804..e4b78f88b994 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -4,20 +4,24 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  nodejs,
+  nodejs_24,
+  npm-lockfile-fix,
   pkg-config,
   vips,
 }:
 
 buildNpmPackage rec {
   pname = "netlify-cli";
-  version = "23.15.0";
+  version = "27.33.0";
 
   src = fetchFromGitHub {
     owner = "netlify";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-y81VmYt5NDXNcipPY4DIWDICF3a0eETJVQRFRATi1Dk=";
+    hash = "sha256-QC71tsak8G1znj0jsKFRYNTFf3SJJZt8B9a2yvhC+DA=";
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+    '';
   };
 
   # Prevent postinstall script from running before package is built
@@ -27,9 +31,9 @@ buildNpmPackage rec {
     touch .git
   '';
 
-  npmDepsHash = "sha256-yKDLaNIofYLsoWvxaZUfY+LyVd/s4NGD+LEmd9Y7CAA=";
+  npmDepsHash = "sha256-BXLA02k1B3T9K9dRk+r5KourHYrJT7grv8ACsKp+hq0=";
 
-  inherit nodejs;
+  nodejs = nodejs_24;
 
   buildInputs = [ vips ];
   nativeBuildInputs = [ pkg-config ];
