From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] servo: 0.8.0 -> 0.9.0
Date: Tue, 15 Dec 2026 19:49:06 +0000
Message-ID: <602924.patch.d05325416791@nixpkgs.nixlore.dev>
In-Reply-To: <602924@nixpkgs.nixlore.dev>
References: <602924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602924/commits/d05325416791ff963c64011aaea694c99084ca2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://servo.org/blog/2026/12/11/servo-0.9.0-release/
changelog: https://github.com/servo/servo/releases/tag/v0.9.0
diff: https://github.com/servo/servo/releases/tag/v0.9.0
(cherry picked from commit f21b475c6e828643adae5d3a9704e3e1ede67e48)
---
 pkgs/by-name/se/servo/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 6cf0d9929c8a..bbe77bb6b697 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -29,7 +29,6 @@
   fontconfig,
   freetype,
   gst_all_1,
-  harfbuzz,
   libGL,
   libunwind,
   libxkbcommon,
@@ -74,13 +73,13 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "servo";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "servo";
     repo = "servo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZoYk5aXHuYSxXjeRfqugMeLSP1vcqm/fNqY67wJSWqI=";
+    hash = "sha256-kDjJcAWQqTle/lBoZwNAjg+q1ack1NlJLdwPuUeTucU=";
     # Breaks reproducibility depending on whether the picked commit
     # has other ref-names or not, which may change over time, i.e. with
     # "ref-names: HEAD -> main" as long this commit is the branch HEAD
@@ -90,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-jkRafwC8BLJ/H9Rx3y0kvocf2MM0oKz6xNhyAdPSBgg=";
+  cargoHash = "sha256-LrtUGdDrO10t2+puY/EiZ687iADXjavKxFQstRNF7RU=";
 
   postPatch = ''
     # The mozjs crates all use cbindgen with `cargo metadata` invocations,
@@ -156,7 +155,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
-    harfbuzz
     libunwind
     libGL
     rust-jemalloc-sys
