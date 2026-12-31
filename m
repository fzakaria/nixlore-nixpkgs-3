From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] md4c: 0.5.3 -> 0.6.0 diff: https://github.com/mity/md4c/compare/release-0.5.3...v0.6.0
Date: Thu, 31 Dec 2026 16:55:18 +0000
Message-ID: <609899.patch.5fc5a7ae68fd@nixpkgs.nixlore.dev>
In-Reply-To: <609899@nixpkgs.nixlore.dev>
References: <609899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609899/commits/5fc5a7ae68fdf5e7d90012f7d8be440b08e0e82b
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md4c/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/md/md4c/package.nix b/pkgs/by-name/md/md4c/package.nix
index 97e85370f603..cb0e0074adc0 100644
--- a/pkgs/by-name/md/md4c/package.nix
+++ b/pkgs/by-name/md/md4c/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "md4c";
-  version = "0.5.3";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "mity";
     repo = "md4c";
-    tag = "release-${finalAttrs.version}";
-    hash = "sha256-rsNJlNLsmTEiAARqQ5TovNWmHNikMiRi8eEyn8o43ao=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n7uYNZLcIWab1d1vpcfCvxdXsyTRoG7BVGsk9hDPKDw=";
   };
 
   outputs = [
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
         "Unicode"). See more details below.
       - Permissive license: MD4C is available under the MIT license.
     '';
-    changelog = "https://github.com/mity/md4c/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/mity/md4c/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "md2html";
