From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] libetebase: use tag and standard pkg-config test name
Date: Thu, 10 Dec 2026 21:06:09 +0000
Message-ID: <600497.patch.14ddab50f625@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/14ddab50f6251860c5da1793b25fb389e6413c23
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e08e723714a6f587d7124bb8d0f14d06d949dfb3)
---
 pkgs/by-name/li/libetebase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
index 8ac432988762..7971c37d2c3b 100644
--- a/pkgs/by-name/li/libetebase/package.nix
+++ b/pkgs/by-name/li/libetebase/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "libetebase";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-B+MfnYbxIbgMHFWWOYhap1MEbV3/NNYuR9goJDTNn9A=";
   };
 
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0
   '';
 
-  passthru.tests.pkgs-config = testers.testMetaPkgConfig libetebase;
+  passthru.tests.pkg-config = testers.testMetaPkgConfig libetebase;
 
   meta = {
     description = "C library for Etebase";
